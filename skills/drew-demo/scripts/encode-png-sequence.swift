import AVFoundation
import CoreGraphics
import Foundation
import ImageIO

struct EncodingError: Error, CustomStringConvertible {
    let description: String
    init(_ description: String) { self.description = description }
}

func readFrame(_ path: URL) throws -> CGImage {
    guard let source = CGImageSourceCreateWithURL(path as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        throw EncodingError("Could not read frame \(path.lastPathComponent)")
    }
    return image
}

func encode(directory: URL, target: URL) async throws {
    let files = FileManager.default
    guard target.pathExtension.lowercased() == "mp4", !files.fileExists(atPath: target.path) else {
        throw EncodingError("Choose a new output path ending in .mp4.")
    }
    let frames = try files.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil)
        .filter { $0.pathExtension == "png" }.sorted { $0.lastPathComponent < $1.lastPathComponent }
    guard let first = frames.first else { throw EncodingError("No PNG frames found.") }
    let image = try readFrame(first)
    let width = image.width
    let height = image.height
    guard width.isMultiple(of: 2), height.isMultiple(of: 2) else {
        throw EncodingError("H.264 needs even frame dimensions; choose an even recording viewport.")
    }

    // Keep AVFoundation's temporary files together on the destination filesystem.
    let stagingDirectory = target.deletingLastPathComponent()
        .appendingPathComponent(".drew-demo-\(UUID().uuidString)", isDirectory: true)
    try files.createDirectory(
        at: stagingDirectory, withIntermediateDirectories: false,
        attributes: [.posixPermissions: 0o700]
    )
    defer { try? files.removeItem(at: stagingDirectory) }
    let staged = stagingDirectory.appendingPathComponent("recording.mp4")
    let writer = try AVAssetWriter(outputURL: staged, fileType: .mp4)
    writer.shouldOptimizeForNetworkUse = true
    let input = AVAssetWriterInput(mediaType: .video, outputSettings: [
        AVVideoCodecKey: AVVideoCodecType.h264,
        AVVideoWidthKey: width,
        AVVideoHeightKey: height,
        AVVideoCompressionPropertiesKey: [AVVideoAverageBitRateKey: 1_500_000],
    ])
    let adaptor = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes: [
        kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA,
        kCVPixelBufferWidthKey as String: width,
        kCVPixelBufferHeightKey as String: height,
        kCVPixelBufferCGImageCompatibilityKey as String: true,
        kCVPixelBufferCGBitmapContextCompatibilityKey as String: true,
    ])
    guard writer.canAdd(input) else { throw EncodingError("H.264 encoding is unavailable.") }
    writer.add(input)
    guard writer.startWriting() else { throw writer.error ?? EncodingError("Could not start the encoder.") }
    defer { if writer.status == .writing { writer.cancelWriting() } }
    writer.startSession(atSourceTime: .zero)
    guard let pool = adaptor.pixelBufferPool else { throw EncodingError("No frame buffer pool.") }

    for (index, frame) in frames.enumerated() {
        let deadline = ContinuousClock.now + .seconds(30)
        while !input.isReadyForMoreMediaData {
            guard writer.status == .writing, ContinuousClock.now < deadline else {
                throw writer.error ?? EncodingError("Encoder stopped accepting frames.")
            }
            try await Task.sleep(for: .milliseconds(5))
        }
        try autoreleasepool {
            let image = try readFrame(frame)
            guard image.width == width, image.height == height else {
                throw EncodingError("Inconsistent dimensions in \(frame.lastPathComponent)")
            }
            var buffer: CVPixelBuffer?
            guard CVPixelBufferPoolCreatePixelBuffer(nil, pool, &buffer) == kCVReturnSuccess,
                  let buffer else { throw EncodingError("Could not allocate a frame buffer.") }
            guard CVPixelBufferLockBaseAddress(buffer, []) == kCVReturnSuccess else {
                throw EncodingError("Could not lock a frame buffer.")
            }
            do {
                defer { CVPixelBufferUnlockBaseAddress(buffer, []) }
                guard let context = CGContext(
                    data: CVPixelBufferGetBaseAddress(buffer), width: width, height: height,
                    bitsPerComponent: 8, bytesPerRow: CVPixelBufferGetBytesPerRow(buffer),
                    space: CGColorSpaceCreateDeviceRGB(),
                    bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue
                ) else { throw EncodingError("Could not initialize a frame.") }
                context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
            }
            guard adaptor.append(buffer, withPresentationTime: CMTime(value: Int64(index), timescale: 25)) else {
                throw writer.error ?? EncodingError("Could not append a video frame.")
            }
        }
    }
    input.markAsFinished()
    await writer.finishWriting()
    guard writer.status == .completed else { throw writer.error ?? EncodingError("Encoding failed.") }
    try files.moveItem(at: staged, to: target)
    print("Encoded \(frames.count) frames (\(width)x\(height), \(Double(frames.count) / 25) s).")
}

do {
    guard CommandLine.arguments.count == 3 else {
        throw EncodingError("Usage: swift encode-png-sequence.swift <zero-padded-png-directory> <new-output.mp4>")
    }
    try await encode(directory: URL(fileURLWithPath: CommandLine.arguments[1]),
                     target: URL(fileURLWithPath: CommandLine.arguments[2]))
} catch {
    FileHandle.standardError.write(Data("drew-demo: \(error)\n".utf8))
    exit(1)
}
