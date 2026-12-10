import CoreGraphics
import Foundation
import ImageIO

func readImage(_ path: String) -> CGImage {
    let url = URL(fileURLWithPath: path) as CFURL
    guard let source = CGImageSourceCreateWithURL(url, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil)
    else { fatalError("Cannot read \(path)") }
    return image
}

let arguments = CommandLine.arguments
let images = [readImage(arguments[1]), readImage(arguments[2])]
precondition(images.allSatisfy { $0.width == 750 })
precondition(images[0].height == images[1].height)
let gap = 24
let width = images[0].width * 2 + gap
let height = images[0].height
guard let canvas = CGContext(
    data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!,
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
) else { fatalError("Cannot create comparison canvas") }
canvas.setFillColor(red: 0.84, green: 0.85, blue: 0.88, alpha: 1)
canvas.fill(CGRect(x: 0, y: 0, width: width, height: height))
for (index, image) in images.enumerated() {
    canvas.draw(image, in: CGRect(x: index * (image.width + gap), y: 0, width: image.width, height: height))
}
let output = URL(fileURLWithPath: arguments[3]) as CFURL
guard let combined = canvas.makeImage(),
      let destination = CGImageDestinationCreateWithURL(output, "public.png" as CFString, 1, nil)
else { fatalError("Cannot create comparison image") }
CGImageDestinationAddImage(destination, combined, nil)
precondition(CGImageDestinationFinalize(destination))
