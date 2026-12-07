//
//  ORBShape.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims
public import OpenRenderBoxCxx

public class ORBShape: NSObject {
    public var boundingRect: CGRect = .null
    public var eoFill = false
    public var isAntialiased: Bool {
        get { renderingMode != .noAntialiasing }
        set { renderingMode = newValue ? .antialiased : .noAntialiasing }
    }
    public var renderingMode: ORBShapeRenderingMode = .antialiased
    public var renderingModeArgument: CGFloat = 0

    public func setInfinite() {}
    public func setEmpty() {}
    public func setRect(_ rect: CGRect) {}
    public func setEllipse(in rect: CGRect) {}
    public func setRoundedRect(_ rect: CGRect, cornerSize: CGSize, cornerStyle: ORBPath.RoundedCornerStyle) {}
    public func setPath(_ path: CGPath) {}
    public func setPath(_ path: ORBPath, transform: CGAffineTransform) {}
    public func setStrokedRect(_ rect: CGRect, lineWidth: CGFloat) {}
    public func setStrokedCircle(at point: CGPoint, radius: CGFloat, lineWidth: CGFloat) {}
    public func setStrokedRoundedRect(
        _ rect: CGRect, cornerRadius: CGFloat, cornerStyle: ORBPath.RoundedCornerStyle, lineWidth: CGFloat
    ) {}
    public func setStrokedPath(
        _ path: ORBPath,
        transform: CGAffineTransform,
        lineWidth: CGFloat,
        lineCap: CGLineCap,
        lineJoin: CGLineJoin,
        miterLimit: CGFloat,
        dashPhase: CGFloat,
        dashPattern: UnsafePointer<CGFloat>?,
        dashCount: Int
    ) {}
}
#endif
