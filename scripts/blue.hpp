#pragma once
// Input: 5 Hz, bottom 112 rows of 852x480 YUV420p video. For each stable
// line emit [start,end) in frames, size, then raw black-on-white pixels.
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>

namespace blue {
constexpr int W = 852, H = 112, Y = W * H, L = 56;
using Byte = unsigned char;
using Frame = std::array<Byte, Y * 3 / 2>;
struct Line {
    std::array<Byte, W * L> ink{};
    int count = 0, left = W, right = -1, top = L, bottom = -1;
};

bool readLine(const Frame &frame, Line &line) {
    const auto u = frame.data() + Y, v = u + Y/4;
    // The dark outline is strongly blue even on white, black or moving
    // backgrounds. Work in native chroma to spare a full RGB conversion.
    std::array<Byte, W * L> dark{}, core{};
    int n = 0, sumY = 0, central = 0;
    for (int y=0; y<L/2; ++y) {
        for (int x=0; x<W/2; ++x) {
            int k=y*(W/2)+x;
            if (u[k] >= 151 && v[k] >= 105 && v[k] <= 134 && frame[2*y*W+2*x]<120) {

                ++n;
                sumY+=2*y;
                central += x>=W/4-36 && x<W/4+36;
            }
        }
    }
    if (n<35 || central<15) return false;
    int cy = std::clamp(sumY/n + 1, 23, 36);
    // Keep light strokes bracketed by navy on at least one axis.
    for (int y=0; y<L; ++y) {
        for (int x=0; x<W; ++x) {
            const int k=(y/2)*(W/2)+x/2;
            dark[y*W+x]=u[k]>145 && v[k]>102 && v[k]<138 && frame[y*W+x]<93;
        }
    }
    auto outlined = [](const Byte *p, int step) {
        return (p[-step] || p[-2*step] || p[-3*step] || p[-4*step]) &&
               (p[ step] || p[ 2*step] || p[ 3*step] || p[ 4*step]);
    };
    for (int y=cy-15; y<=cy+15; ++y) {
        for (int x=4; x<W-4; ++x) {
            int p=y*W+x;
            if(frame[p] < 108) continue;
            if(!outlined(&dark[p],1) && !outlined(&dark[p],W)) continue;
            core[p]=1;
            ++line.count;
            line.top=std::min(line.top,y);
            line.bottom=std::max(line.bottom,y);
            line.left=std::min(line.left,x);
            line.right=std::max(line.right,x);
        }
    }
    // Include antialiased pixels just beyond each detected stroke.
    for (int y=cy-16; y<=cy+16; ++y) {
        for (int x=line.left-1; x<=line.right+1; ++x) {
            int p=y*W+x;
            if(core[p]||core[p-1]||core[p+1]||core[p-W]||core[p+W])
                line.ink[p]=std::clamp((frame[p]-53)*17/10,0,255);
        }
    }
    return line.count>=30 && line.bottom-line.top>=8 && line.left<W/2+24 && line.right>W/2-24;
}

bool changed(const Line &prev, const Line &cur) {
    const int total=prev.count+cur.count;
    int delta=0;
    for (int k=0;k<W*L;++k)
        delta += (prev.ink[k]>=106)!=(cur.ink[k]>=106);
    return delta*100 > total*24;
}

void emit(FILE *output, int start, int end, const Line &line) {
    if (start<0 || end<=start) return;
    int left=std::max(0,line.left-3), right=std::min(W,line.right+4);
    int top=std::max(0,line.top-3), bottom=std::min(L,line.bottom+4);
    int w=right-left+12,h=bottom-top+12;
    std::vector<Byte> pixels(w*h,255);
    for(int y=top;y<bottom;++y)
        for(int x=left;x<right;++x)
            pixels[(y-top+6)*w+x-left+6]=255-line.ink[y*W+x];
    std::fprintf(output, "%d %d %d %d\n",start,end,w,h);
    std::fwrite(pixels.data(),1,pixels.size(),output);
}

struct Segment {
    explicit Segment(FILE *file) : output(file) {}
    FILE *output;
    int start=-1;
    Line last, saved;
    void process(const Frame &frame, int i) {
        Line cur;
        bool valid=readLine(frame,cur);
        if(start>=0 && (!valid || changed(last,cur))) {
            emit(output,start,i,saved);
            start=-1;
        }
        if(valid) {
            if(start<0) start=i;
            if(i-start<=2) saved=cur;
            last=cur;
        }
    }
    void finish(int end) {emit(output,start,end,saved);}
};
} // namespace blue
