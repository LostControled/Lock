import AppKit
import Foundation

let root = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let iconSet = root.appendingPathComponent("Assets.xcassets/AppIcon.appiconset", isDirectory: true)
try FileManager.default.createDirectory(at: iconSet, withIntermediateDirectories: true)
let size = 1024
let image = NSImage(size: NSSize(width: size, height: size))
image.lockFocus()
guard let context = NSGraphicsContext.current?.cgContext else { fatalError("No drawing context") }
context.saveGState()
let colors = [
 NSColor(calibratedRed: 0.035, green: 0.12, blue: 0.27, alpha: 1).cgColor,
 NSColor(calibratedRed: 0.04, green: 0.34, blue: 0.62, alpha: 1).cgColor,
 NSColor(calibratedRed: 0.025, green: 0.08, blue: 0.20, alpha: 1).cgColor
] as CFArray
if let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: [0, 0.55, 1]) {
 context.drawLinearGradient(gradient, start: CGPoint(x: 120, y: 950), end: CGPoint(x: 900, y: 70), options: [])
}
let circle = CGRect(x: 150, y: 150, width: 724, height: 724)
context.setFillColor(NSColor.white.withAlphaComponent(0.075).cgColor)
context.fillEllipse(in: circle)
context.setStrokeColor(NSColor.white.withAlphaComponent(0.22).cgColor)
context.setLineWidth(8)
context.strokeEllipse(in: circle.insetBy(dx: 4, dy: 4))
let symbol = NSImage(systemSymbolName: "arrow.clockwise", accessibilityDescription: "Reboot")!
let symbolConfig = NSImage.SymbolConfiguration(pointSize: 430, weight: .medium).applying(NSImage.SymbolConfiguration(paletteColors: [.white]))
let symbolImage = symbol.withSymbolConfiguration(symbolConfig)!
let s = symbolImage.size
symbolImage.draw(in: CGRect(x: (1024-s.width)/2, y: (1024-s.height)/2, width: s.width, height: s.height), from: .zero, operation: .sourceOver, fraction: 1)
context.restoreGState()
image.unlockFocus()
guard let tiff = image.tiffRepresentation, let bitmap = NSBitmapImageRep(data: tiff), let png = bitmap.representation(using: .png, properties: [:]) else { fatalError("PNG encode failed") }
try png.write(to: iconSet.appendingPathComponent("AppIcon.png"))
let contents = """
{"images":[{"filename":"AppIcon.png","idiom":"universal","platform":"ios","size":"1024x1024"}],"info":{"author":"xcode","version":1}}
"""
try contents.write(to: iconSet.appendingPathComponent("Contents.json"), atomically: true, encoding: .utf8)
