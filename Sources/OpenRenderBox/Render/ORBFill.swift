//
//  ORBFill.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims
public import OpenRenderBoxCxx

public class ORBFill: NSObject {
    public func setColor(_ color: ORBColor) {}
    public func concat(_ transform: CGAffineTransform) {}
    public func setShader(_ shader: ORBShader, bounds: UnsafePointer<CGRect>?, flags: UInt32) {}

    public func setImage(_ image: ORBImage, transform: CGAffineTransform, interpolation: ORBInterpolationMode, tint: ORBColor, flags: UInt32) {}
    public func set9PartImage(
        _ image: ORBImage, transform: CGAffineTransform, destination: CGRect, insets: ORBImageCapInsets,
        repeats: Bool, interpolation: ORBInterpolationMode, tint: ORBColor, flags: UInt32
    ) {}
    public func setTiledImage(_ image: ORBImage, transform: CGAffineTransform, source: CGRect, interpolation: ORBInterpolationMode, tint: ORBColor, flags: UInt32) {}

    public func setAxial(
        start: CGPoint, end: CGPoint, count: Int, colors: UnsafePointer<ORBColor>, locations: UnsafePointer<CGFloat>?, flags: ORBGradientFlags
    ) {}
    public func setRadial(
        center: CGPoint, start: CGFloat, end: CGFloat, count: Int, colors: UnsafePointer<ORBColor>, locations: UnsafePointer<CGFloat>?, flags: ORBGradientFlags
    ) {}
    public func setRadial(
        start: CGPoint, startRadius: CGFloat, end: CGPoint, endRadius: CGFloat, count: Int,
        colors: UnsafePointer<ORBColor>, locations: UnsafePointer<CGFloat>?, flags: ORBGradientFlags
    ) {}
    public func setConic(
        center: CGPoint, angle: CGFloat, count: Int, colors: UnsafePointer<ORBColor>, locations: UnsafePointer<CGFloat>?, flags: ORBGradientFlags
    ) {}
    public func setAngular(
        center: CGPoint, start: CGFloat, end: CGFloat, count: Int, colors: UnsafePointer<ORBColor>,
        colorSpace: ORBColor.ColorSpace, locations: UnsafePointer<CGFloat>?, flags: ORBGradientFlags
    ) {}
    public func setMesh(
        type: UInt32, positions: UnsafePointer<Float>, colors: UnsafePointer<ORBColor>, count: UInt, width: UInt,
        background: ORBColor, colorSpace: ORBColor.ColorSpace, flags: UInt32
    ) {}
}
#endif
