//
//  ORBDrawingState.swift
//  OpenRenderBox

#if !canImport(ObjectiveC)
public import Foundation
public import OpenCoreGraphicsShims
public import OpenRenderBoxCxx

extension ORBDrawingState {
    init(borrowing list: ORBDisplayList) {
        self.init(rawValue: OpaquePointer(Unmanaged.passUnretained(list).toOpaque()))
    }

    private var owner: Unmanaged<ORBDisplayList> {
        .fromOpaque(UnsafeRawPointer(rawValue))
    }

    public var displayList: ORBDisplayList { owner.takeUnretainedValue() }
    public var defaultColorSpace: ORBColor.ColorSpace { displayList.defaultColorSpace }
    public var clipBoundingBox: CGRect { .null }

    public func copy() -> Self {
        _ = owner.retain()
        return self
    }

    public func destroy() { owner.release() }

    public var ctm: CGAffineTransform {
        get { .identity }
        nonmutating set {}
    }

    public func concatenate(_ transform: CGAffineTransform) {}
    public func translate(x: CGFloat, y: CGFloat) {}
    public func scale(x: CGFloat, y: CGFloat) {}
    public func rotate(by radians: CGFloat) {}

    public func clip(shape: ORBShape, alpha: Float, mode: UInt32) {}
    public func draw(shape: ORBShape, fill: ORBFill, alpha: Float, blendMode: ORBBlendMode) {}
    public func draw(contents: any ORBDisplayListContents, alpha: Float) {}
    public func beginLayer(flags: UInt32) -> Self { self }
    public func draw(layer: Self, alpha: Float, blendMode: ORBBlendMode) {}
    public func clip(layer: Self, alpha: Float, mode: UInt32) {}

    public static func from(_ context: CGContext, alpha: UnsafeMutablePointer<Float>, blendMode: UnsafeMutablePointer<ORBBlendMode>) -> Self? { nil }

    public func beginCGContext(alpha: Float, flags: UInt32) -> CGContext {
        displayList.beginCGContext(withAlpha: alpha, flags: flags)
    }

    public func endCGContext() {}

    public func addProjection(_ matrix: UnsafePointer<Float>) {}
    public func addBlur(radius: CGFloat, bounds: CGRect, flags: UInt32) {}
    public func addVariableBlur(radius: CGFloat, mask: ORBFill, bounds: CGRect, flags: UInt32) {}
    public func addColorMatrix(_ matrix: UnsafePointer<Float>, flags: UInt32) {}
    public func addColorMultiply(_ color: ORBColor, flags: UInt32) {}
    public func addHueRotation(_ radians: CGFloat, flags: UInt32) {}
    public func addSaturation(_ amount: Float, flags: UInt32) {}
    public func addBrightness(_ amount: Float, flags: UInt32) {}
    public func addContrast(_ amount: Float, flags: UInt32) {}
    public func addColorInvert(_ amount: Float, flags: UInt32) {}
    public func addGrayscale(_ amount: Float, flags: UInt32) {}
    public func addLuminanceToAlpha(flags: UInt32) {}
    public func addAlphaThreshold(min: Float, max: Float, color: ORBColor) {}
    public func addShadow(radius: CGFloat, midpoint: Float, offset: CGSize, color: ORBColor, colorSpace: ORBColor.ColorSpace, blendMode: ORBBlendMode, flags: UInt32) {}
    public func addShader(_ shader: ORBShader, maxSampleOffset: CGSize, bounds: UnsafePointer<CGRect>?, flags: UInt32) {}
    public func addMonochrome(amount: Float, color: ORBColor, bias: Float, flags: UInt32) {}
    public func addLuminanceCurve(_ curve: UnsafePointer<Float>, color: ORBColor, flags: UInt32) {}
    public func addColorCurves(_ curves: UnsafePointer<Float>, flags: UInt32) {}
}
#endif
