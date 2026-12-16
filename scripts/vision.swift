import Foundation
import ImageIO
import Vision

// One cropped subtitle line per PNG. Keep empty and failed frames in the output
// so the caller can match every result to its original timestamp.
struct Line: Encodable {
    let file: String
    var text = ""
    var confidence: Float = 0
    var error: String?
}

func lineFrom(_ url: URL, _ fragments: [VNRecognizedTextObservation]) -> Line {
    var line = Line(file: url.lastPathComponent)
    for fragment in fragments.sorted(by: { $0.boundingBox.minX < $1.boundingBox.minX }) {
        guard let match = fragment.topCandidates(1).first else { continue }
        let text = match.string.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { continue }
        // Use the least confident fragment for review of the whole line.
        line.confidence = line.text.isEmpty ? match.confidence : min(line.confidence, match.confidence)
        line.text += text
    }
    return line
}

func recognize(_ url: URL, with request: VNRecognizeTextRequest) -> Line {
    do {
        request.minimumTextHeight = 0.12
        try VNImageRequestHandler(url: url, options: [:]).perform([request])
        return lineFrom(url, request.results ?? [])
    } catch {
        return Line(file: url.lastPathComponent, error: error.localizedDescription)
    }
}

// Vision and Core Graphics both use a bottom-left origin. Stack the first
// subtitle at the top of the sheet and save its original row in the output.
func recognizeBatch(_ urls: [URL], with request: VNRecognizeTextRequest) -> [Line] {
    func individually() -> [Line] { urls.map { recognize($0, with: request) } }
    guard urls.count > 1 else { return individually() }
    let crops = urls.map { url -> CGImage? in
        guard let source = CGImageSourceCreateWithURL(url as CFURL, nil) else { return nil }
        return CGImageSourceCreateImageAtIndex(source, 0, nil)
    }
    let width = (crops.compactMap { $0?.width }.max() ?? 0) + 24
    let rowHeight = (crops.compactMap { $0?.height }.max() ?? 0) + 16
    let height = rowHeight * urls.count
    guard width <= 4096, height <= 4096, let canvas = CGContext(
        data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
        space: CGColorSpaceCreateDeviceGray(), bitmapInfo: CGImageAlphaInfo.none.rawValue
    ) else { return individually() }
    canvas.setFillColor(gray: 1, alpha: 1)
    canvas.fill(CGRect(x: 0, y: 0, width: width, height: height))
    for (i, crop) in crops.enumerated() {
        guard let crop else { continue }
        let y = height - (i + 1) * rowHeight + (rowHeight - crop.height) / 2
        canvas.draw(crop, in: CGRect(x: (width - crop.width) / 2, y: y,
                                    width: crop.width, height: crop.height))
    }
    guard let sheet = canvas.makeImage() else { return individually() }
    request.minimumTextHeight = 0.12 / Float(urls.count)
    do {
        try VNImageRequestHandler(cgImage: sheet, options: [:]).perform([request])
    } catch {
        return individually()
    }
    var rows = Array(repeating: [VNRecognizedTextObservation](), count: urls.count)
    var doubtful = Set<Int>()
    for observation in request.results ?? [] {
        let box = observation.boundingBox
        let row = Int((1 - box.midY) * CGFloat(urls.count))
        guard rows.indices.contains(row) else { continue }
        let first = Int((1 - box.maxY) * CGFloat(urls.count))
        let last = Int((1 - box.minY) * CGFloat(urls.count))
        if first != last {
            doubtful.formUnion(first...last)
        } else {
            rows[row].append(observation)
        }
    }
    return urls.indices.map { i in
        let line = lineFrom(urls[i], rows[i])
        if crops[i] == nil || line.text.isEmpty || doubtful.contains(i) {
            return recognize(urls[i], with: request)
        }
        if line.confidence < 0.4 {
            let retry = recognize(urls[i], with: request)
            if retry.confidence > line.confidence { return retry }
        }
        return line
    }
}

guard CommandLine.arguments.count == 2 else {
    FileHandle.standardError.write(Data("Usage: vision <png-directory>\n".utf8))
    exit(2)
}

do {
    let directory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
    let images = try FileManager.default.contentsOfDirectory(
        at: directory, includingPropertiesForKeys: nil, options: [.skipsHiddenFiles]
    ).filter { $0.pathExtension.lowercased() == "png" }
     .sorted { $0.lastPathComponent < $1.lastPathComponent }

    let request = VNRecognizeTextRequest()
    request.recognitionLevel = .accurate
    request.recognitionLanguages = ["zh-Hans", "en-US"]
    request.usesLanguageCorrection = true
    let encoder = JSONEncoder()
    let batchSize = 16
    for start in stride(from: 0, to: images.count, by: batchSize) {
        try autoreleasepool {
            let batch = Array(images[start..<min(start + batchSize, images.count)])
            for line in recognizeBatch(batch, with: request) {
                var record = try encoder.encode(line)
                record.append(0x0a)
                try FileHandle.standardOutput.write(contentsOf: record)
            }
        }
    }
} catch {
    FileHandle.standardError.write(Data("vision: \(error.localizedDescription)\n".utf8))
    exit(1)
}
