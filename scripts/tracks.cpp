// ffmpeg streams a single bottom strip into both detectors. Each writes its
// own sequence of timing headers and grayscale images for the OCR stage.
#include "blue.hpp"
#include "white.hpp"

int main(int argc, char **argv) {
    if (argc != 3) return 2;
    auto b = std::fopen(argv[1], "wb");
    auto w = std::fopen(argv[2], "wb");
    if (!b || !w) return 1;
    blue::Segment blueTrack{b};
    white::Segment whiteTrack{w};
    int n=0;
    blue::Frame frame;
    while (size_t got = std::fread(frame.data(), 1, frame.size(), stdin)) {
        if (got != frame.size()) return 2;
        blueTrack.process(frame, n);
        whiteTrack.process(frame, n++);
    }
    blueTrack.finish(n);
    whiteTrack.finish();
    int rc = std::fclose(b) | std::fclose(w);
    return rc || std::ferror(stdin) || !n;
}
