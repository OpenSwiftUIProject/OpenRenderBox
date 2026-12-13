//
//  ORBImage.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims

public enum ORBImageType: Int32 {
    case cgImage = 0
    case ioSurface = 1
    case rbSurface = 2
    case mtlTexture = 4
}

public struct ORBImage {
    public var type: ORBImageType
    public var data: UnsafeMutableRawPointer?

    public init(type: ORBImageType = .cgImage, data: UnsafeMutableRawPointer? = nil) {
        self.type = type
        self.data = data
    }

    public init(_ image: CGImage) { self.init() }
    public init(surface: IOSurfaceRef) { self.init() }

    public func copyCGImage() -> CGImage? { nil }

    public static func transform(for destination: CGRect) -> CGAffineTransform { .identity }
    public static func tiledTransform(pixelSize: CGSize, scale: CGFloat, origin: CGPoint, source: CGRect) -> CGAffineTransform { .identity }
}

public struct ORBImageCapInsets {
    public var top, left, bottom, right: CGFloat

    public init(top: CGFloat = 0, left: CGFloat = 0, bottom: CGFloat = 0, right: CGFloat = 0) {
        self.top = top
        self.left = left
        self.bottom = bottom
        self.right = right
    }
}
#endif
