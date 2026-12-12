//
//  ORBImageRenderer.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
#if canImport(Dispatch)
public import Dispatch
#endif
public import Foundation
public import OpenCoreGraphicsShims
import OpenRenderBoxCxx

public struct ORBImageRendererProperty: RawRepresentable, Hashable, Sendable {
    public let rawValue: String

    public init(_ rawValue: String) {
        self.rawValue = rawValue
    }

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let scale = ORBImageRendererProperty("scale")
    public static let colorMode = ORBImageRendererProperty("colorMode")
    public static let opaque = ORBImageRendererProperty("opaque")
    public static let backgroundGPUMode = ORBImageRendererProperty("backgroundGPUMode")
}

public protocol ORBImageRenderer: AnyObject {
    func renderImage(
        in rect: CGRect,
        options: [ORBImageRendererProperty: Any]?,
        renderer: (ORBDisplayList) -> Void
    ) -> CGImage?

    #if canImport(Dispatch)
    func renderImage(
        in rect: CGRect,
        options: [ORBImageRendererProperty: Any]?,
        renderer: (ORBDisplayList) -> Void,
        completionQueue queue: DispatchQueue,
        handler: @escaping (CGImage?) -> Void
    )
    #endif
}

#if canImport(Dispatch)
extension ORBImageRenderer {
    public func renderImage(
        in rect: CGRect,
        options: [ORBImageRendererProperty: Any]?,
        renderer: (ORBDisplayList) -> Void,
        completionQueue queue: DispatchQueue,
        handler: @escaping (CGImage?) -> Void
    ) {
        let image = renderImage(in: rect, options: options, renderer: renderer)
        queue.async {
            handler(image)
        }
    }
}
#endif

public final class ORBNullDevice: NSObject, ORBImageRenderer {
    private static let instance = ORBNullDevice()

    public static func shared() -> ORBNullDevice { instance }

    public func renderImage(
        in rect: CGRect,
        options: [ORBImageRendererProperty: Any]?,
        renderer: (ORBDisplayList) -> Void
    ) -> CGImage? {
        let scale = options?[.scale] as? CGFloat ?? CGFloat((options?[.scale] as? NSNumber)?.doubleValue ?? 1)
        let width = ceil(rect.size.width * scale)
        let height = ceil(rect.size.height * scale)
        guard scale > 0, width > 0, height > 0, width.isFinite, height.isFinite else { return nil }

        let mode = (options?[.colorMode] as? NSNumber)?.int32Value ?? 0
        let list = ORBDisplayList()
        list.profile = 1
        list.deviceScale = 1
        list.contentRect = CGRect(x: 0, y: 0, width: width, height: height)
        list.defaultColorSpace = ORBColor.Mode(rawValue: mode).workingColorSpace
        list.linearColors = list.defaultColorSpace == .linearSRGB
        list.CTM = CGAffineTransform(scaleX: scale, y: scale).translatedBy(x: -rect.origin.x, y: -rect.origin.y)
        renderer(list)

        // Display list replay into a bitmap is not implemented yet.
        return nil
    }
}

extension ORBDevice: ORBImageRenderer {
    public func renderImage(
        in rect: CGRect,
        options: [ORBImageRendererProperty: Any]?,
        renderer: (ORBDisplayList) -> Void
    ) -> CGImage? {
        ORBNullDevice.shared().renderImage(in: rect, options: options, renderer: renderer)
    }
}
#endif
