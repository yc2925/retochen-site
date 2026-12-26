// Re-encodes a video (or an animated GIF) to a web-sized H.264 MP4.
// usage: swift transcode.swift <in> <out.mp4> <maxWidth> <videoKbps> [--mute]
import AVFoundation
import ImageIO
import CoreVideo

let a = CommandLine.arguments
guard a.count >= 5 else { print("usage: in out maxWidth kbps [--mute]"); exit(1) }
let inURL = URL(fileURLWithPath: a[1]), outURL = URL(fileURLWithPath: a[2])
let maxW = Double(a[3])!, kbps = Int(a[4])!, mute = a.contains("--mute")
try? FileManager.default.removeItem(at: outURL)

func even(_ x: Double) -> Int { max(2, Int(x / 2) * 2) }
func videoSettings(_ w: Int, _ h: Int, fps: Double) -> [String: Any] {
  [AVVideoCodecKey: AVVideoCodecType.h264, AVVideoWidthKey: w, AVVideoHeightKey: h,
   AVVideoCompressionPropertiesKey: [AVVideoAverageBitRateKey: kbps * 1000,
     AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel,
     AVVideoMaxKeyFrameIntervalKey: Int(fps * 2)]]
}

if inURL.pathExtension.lowercased() == "gif" {
  // ---- animated GIF -> MP4
  guard let src = CGImageSourceCreateWithURL(inURL as CFURL, nil) else { exit(2) }
  let n = CGImageSourceGetCount(src)
  let first = CGImageSourceCreateImageAtIndex(src, 0, nil)!
  let s = min(1, maxW / Double(first.width))
  let w = even(Double(first.width) * s), h = even(Double(first.height) * s)
  let writer = try AVAssetWriter(outputURL: outURL, fileType: .mp4)
  let input = AVAssetWriterInput(mediaType: .video, outputSettings: videoSettings(w, h, fps: 25))
  let ad = AVAssetWriterInputPixelBufferAdaptor(assetWriterInput: input, sourcePixelBufferAttributes:
    [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32ARGB, kCVPixelBufferWidthKey as String: w, kCVPixelBufferHeightKey as String: h])
  writer.add(input); writer.startWriting(); writer.startSession(atSourceTime: .zero)
  var t = 0.0
  for i in 0..<n {
    guard let img = CGImageSourceCreateImageAtIndex(src, i, nil) else { continue }
    let props = CGImageSourceCopyPropertiesAtIndex(src, i, nil) as? [CFString: Any]
    let gif = props?[kCGImagePropertyGIFDictionary] as? [CFString: Any]
    var d = (gif?[kCGImagePropertyGIFUnclampedDelayTime] as? Double) ?? (gif?[kCGImagePropertyGIFDelayTime] as? Double) ?? 0.1
    if d < 0.02 { d = 0.1 }
    var pb: CVPixelBuffer?
    CVPixelBufferPoolCreatePixelBuffer(nil, ad.pixelBufferPool!, &pb)
    CVPixelBufferLockBaseAddress(pb!, [])
    let ctx = CGContext(data: CVPixelBufferGetBaseAddress(pb!), width: w, height: h, bitsPerComponent: 8,
      bytesPerRow: CVPixelBufferGetBytesPerRow(pb!), space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.noneSkipFirst.rawValue)!
    ctx.setFillColor(CGColor(red: 0, green: 0, blue: 0, alpha: 1)); ctx.fill(CGRect(x: 0, y: 0, width: w, height: h))
    ctx.interpolationQuality = .high
    ctx.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h))
    CVPixelBufferUnlockBaseAddress(pb!, [])
    while !input.isReadyForMoreMediaData { usleep(2000) }
    ad.append(pb!, withPresentationTime: CMTime(seconds: t, preferredTimescale: 600))
    t += d
  }
  input.markAsFinished()
  let sem = DispatchSemaphore(value: 0)
  writer.endSession(atSourceTime: CMTime(seconds: t, preferredTimescale: 600))
  writer.finishWriting { sem.signal() }; sem.wait()
  print("gif frames \(n) \(w)x\(h) \(String(format: "%.1f", t))s status \(writer.status.rawValue)")
  exit(writer.status == .completed ? 0 : 3)
}

// ---- video -> MP4
let asset = AVURLAsset(url: inURL)
let sem0 = DispatchSemaphore(value: 0)
var vTrack: AVAssetTrack?, aTrack: AVAssetTrack?
var natural = CGSize.zero, transform = CGAffineTransform.identity, fps: Float = 30
Task {
  vTrack = try? await asset.loadTracks(withMediaType: .video).first
  aTrack = try? await asset.loadTracks(withMediaType: .audio).first
  if let v = vTrack {
    natural = (try? await v.load(.naturalSize)) ?? .zero
    transform = (try? await v.load(.preferredTransform)) ?? .identity
    fps = (try? await v.load(.nominalFrameRate)) ?? 30
  }
  sem0.signal()
}
sem0.wait()
guard let vt = vTrack else { print("no video track"); exit(2) }
let s = min(1, maxW / Double(natural.width))
let w = even(Double(natural.width) * s), h = even(Double(natural.height) * s)
let reader = try AVAssetReader(asset: asset)
let vOut = AVAssetReaderTrackOutput(track: vt, outputSettings: [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange])
reader.add(vOut)
var aOut: AVAssetReaderTrackOutput?
if !mute, let at = aTrack {
  aOut = AVAssetReaderTrackOutput(track: at, outputSettings: [AVFormatIDKey: kAudioFormatLinearPCM])
  reader.add(aOut!)
}
let writer = try AVAssetWriter(outputURL: outURL, fileType: .mp4)
writer.shouldOptimizeForNetworkUse = true
var vs = videoSettings(w, h, fps: Double(fps))
vs[AVVideoScalingModeKey] = AVVideoScalingModeResizeAspect
let vIn = AVAssetWriterInput(mediaType: .video, outputSettings: vs)
vIn.transform = transform; vIn.expectsMediaDataInRealTime = false
writer.add(vIn)
var aIn: AVAssetWriterInput?
if aOut != nil {
  aIn = AVAssetWriterInput(mediaType: .audio, outputSettings: [AVFormatIDKey: kAudioFormatMPEG4AAC, AVNumberOfChannelsKey: 2, AVSampleRateKey: 48000, AVEncoderBitRateKey: 128000])
  writer.add(aIn!)
}
reader.startReading(); writer.startWriting(); writer.startSession(atSourceTime: .zero)
let group = DispatchGroup()
func pump(_ input: AVAssetWriterInput, _ out: AVAssetReaderTrackOutput, _ q: String) {
  group.enter()
  input.requestMediaDataWhenReady(on: DispatchQueue(label: q)) {
    while input.isReadyForMoreMediaData {
      if let b = out.copyNextSampleBuffer() { input.append(b) } else { input.markAsFinished(); group.leave(); return }
    }
  }
}
pump(vIn, vOut, "v")
if let ai = aIn, let ao = aOut { pump(ai, ao, "a") }
group.wait()
let sem = DispatchSemaphore(value: 0)
writer.finishWriting { sem.signal() }; sem.wait()
print("video \(w)x\(h) status \(writer.status.rawValue) \(writer.error?.localizedDescription ?? "")")
exit(writer.status == .completed ? 0 : 3)
