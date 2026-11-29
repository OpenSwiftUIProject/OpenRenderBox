//
//  ORBImage.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims

public struct ORBImage {
    public var type: Int32
    public var data: UnsafeMutableRawPointer?

    public init(type: Int32 = 0, data: UnsafeMutableRawPointer? = nil) {
        self.type = type
        self.data = data
    }

    public init(_ image: CGImage) { self.init() }
    public init(surface: IOSurfaceRef) { self.init() }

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
