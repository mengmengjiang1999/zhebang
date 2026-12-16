#pragma once
// Extract the original drama's fixed white subtitles, below the blue commentary.
// stdin: 852x112 YUV420p bottom strip at 5 fps.  Each output header gives the
// half-open frame range and dimensions of the following grayscale OCR image.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>

namespace white {
using Byte = uint8_t;
constexpr int W = 852, H = 112, Size = W * H;
constexpr int Top = 49, Rows = 30, Pad = 6;
using Frame = std::array<Byte, Size * 3 / 2>;
using Mask = std::array<uint32_t, W>;

struct Line {
    Mask ink{};
    int left = 0, right = 0, area = 0;
};

// A stroke has a dark outline on BOTH sides. This also rejects most of the
// costumes, white skies and bright backgrounds that pass a color threshold.
bool stroke(const Byte *p, int step) {
    return (p[-step] < 78 || p[-2*step] < 78 || p[-3*step] < 78) &&
           (p[ step] < 78 || p[ 2*step] < 78 || p[ 3*step] < 78);
}

Line detect(const Frame &frame) {
    Line line;
    for (int y = 0; y < Rows; ++y) {
        const Byte *luma = frame.data() + (y + Top) * W;
        const Byte *u = frame.data() + Size + ((y + Top) / 2) * (W / 2);
        const Byte *v = u + Size / 4;
        for (int x = 4; x < W-4; ++x) {
            if (luma[x] < 171 || std::abs(u[x/2] - 128) > 17 ||
                std::abs(v[x/2] - 128) > 17) continue;
            if (stroke(luma + x, 1) || stroke(luma + x, W))
                line.ink[x] |= 1u << y;
        }
    }

    // Keep dense groups of strokes, rejecting isolated highlights near the text.
    std::array<int, W+1> sums{};
    for (int x = 0; x < W; ++x)
        sums[x+1] = sums[x] + __builtin_popcount(line.ink[x]);
    for (int x = 0; x < W; ++x)
        if (sums[std::min(W,x+10)] - sums[std::max(0,x-9)] < 16)
            line.ink[x] = 0;

    // A centered line may contain spaces between names or phrases.
    int start = 0, last = -100, count = 0;
    for (int x = 0; x <= W; ++x) {
        if (x < W && !line.ink[x]) continue;
        if (x - last > 26 || x == W) {
            if (count >= 34 && last - start >= 12 &&
                std::abs(start + last + 1 - W) <= 54 && count > line.area) {
                line.left = start;
                line.right = last + 1;
                line.area = count;
            }
            start = x;
            count = 0;
        }
        if (x < W) count += __builtin_popcount(line.ink[x]);
        last = x;
    }
    if (line.area) {
        // Every original line has the same center. A stray bright edge may
        // attach itself to either side, so cap the wider half by the other.
        int radius = std::min(W/2-line.left, line.right-W/2) + 4;
        line.left = std::max(line.left, W/2-radius);
        line.right = std::min(line.right, W/2+radius);
        uint32_t rows = 0;
        line.area = 0;
        for (int x = line.left; x < line.right; ++x) {
            rows |= line.ink[x];
            line.area += __builtin_popcount(line.ink[x]);
        }
        if (!(rows & 0x3ffu) || !(rows >> 20) || line.area < 34)
            line.area = 0;
    }
    return line;
}

bool same(const Line &a, const Line &b) {
    if (std::abs(a.left-b.left) > 24 || std::abs(a.right-b.right) > 24)
        return false;
    int common = 0;
    for (int x = std::max(a.left,b.left); x < std::min(a.right,b.right); ++x)
        common += __builtin_popcount(a.ink[x] & b.ink[x]);
    return common * 200 >= 72 * (a.area + b.area);
}

// A dense character like 董 can have no dark separators near its center.
// Grow out from the seeds over connected bright strokes to recover these
// interiors, without including bright background behind the black outline.
std::vector<Byte> render(const Frame &frame, const Line &line) {
    int width = line.right - line.left + 2*Pad;
    std::vector<Byte> image(width * (Rows + 2*Pad), 255);
    std::vector<int> queue;
    auto visit = [&](int x, int y) {
        int index = (Pad+y)*width + Pad+x-line.left;
        if (image[index] != 255) return;
        int level = frame[(Top+y)*W+x];
        if (level <= 65) return;
        image[index] = 255 - std::min((level-65)*3/2, 255);
        if (level >= 122) queue.push_back(y*W+x);
    };
    for (int x = line.left; x < line.right; ++x)
        for (int y = 0; y < Rows; ++y)
            if ((line.ink[x] >> y) & 1u) visit(x,y);
    for (size_t i = 0; i < queue.size(); ++i) {
        int x = queue[i] % W, y = queue[i] / W;
        if (x > line.left-2) visit(x-1,y);
        if (x < line.right+1) visit(x+1,y);
        if (y > 0) visit(x,y-1);
        if (y+1 < Rows) visit(x,y+1);
    }
    return image;
}

struct Segment {
    explicit Segment(FILE *file) : output(file) {}
    FILE *output;
    Line line;
    int begin = 0, end = 0, samples = 0;
    std::vector<Byte> image;

    void finish() {
        if (samples >= 2) {
            std::fprintf(output, "%d %d %d %d\n", begin, end, line.right-line.left+2*Pad, Rows+2*Pad);
            std::fwrite(image.data(), 1, image.size(), output);
        }
        samples = 0;
    }

    void process(const Frame &frame, int n) {
        Line current = detect(frame);
        if (!current.area) {
            if (samples && n > end) finish();
            return;
        }
        if (samples && !same(line, current)) finish();
        if (!samples) begin = n;
        // More intact strokes generally indicate a cleaner keyframe.
        if (!samples || current.area > line.area) {
            line = current;
            image = render(frame, line);
        }
        ++samples;
        end = n+1;
    }
};
} // namespace
