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
    public var identifier: UInt32 { 0 }
    public func setIdentifier(_ identifier: UInt32, namespace: UUID?) {}
    public var identifierNamespace: ORBUUID { ORBUUID() }
    public func setIdentifier(_ identifier: UInt32, in ns: ORBUUID) {}
    public func setTransition(_ transition: ORBTransition?) {}
    public func setAttribute(_ value: Any, forKey attribute: UInt32) {}
    public func addAnimation(_ animation: ORBAnimation?, id: ORBUUID) {}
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

    public func clip(shape: ORBShape, mode: UInt32) {}
    public func clip(shape: ORBShape, alpha: Float, mode: UInt32) {}
    public func draw(shape: ORBShape, fill: ORBFill, alpha: Float, blendMode: ORBBlendMode) {}
    public func draw(contents: any ORBDisplayListContents) {}
    public func draw(contents: any ORBDisplayListContents, alpha: Float) {}
    public func beginLayer(flags: ORBLayerFlags) -> Self { self }
    public func draw(layer: Self, alpha: Float, blendMode: ORBBlendMode) {}
    public func clip(layer: Self, alpha: Float, mode: UInt32) {}

    public static func from(_ context: CGContext, alpha: UnsafeMutablePointer<Float>, blendMode: UnsafeMutablePointer<ORBBlendMode>) -> Self? { nil }

    public func beginCGContext(alpha: Float, flags: UInt32) -> CGContext {
        displayList.beginCGContext(withAlpha: alpha, flags: flags)
    }

    public func endCGContext() {}

    public func addPredicate(_ predicate: ORBDisplayListPredicate) {}
    public func addTransform(_ transform: ORBDisplayListTransform) {}
    public func addProjection(_ matrix: UnsafePointer<Float>) {}
    public func addAffineTransform(_ transform: UnsafePointer<CGAffineTransform>) {}
    public func addRotation(angle: CGFloat, anchor: CGPoint) {}
    public func addRotation3D(
        angle: CGFloat,
        axisX: Float, axisY: Float, axisZ: Float,
        anchorX: Float, anchorY: Float, anchorZ: Float,
        perspective: CGFloat,
        flipWidth: CGFloat
    ) {}
    public func addPathProjection(
        startPoint: CGPoint,
        endPoint: CGPoint,
        path: ORBPath,
        transform: UnsafePointer<CGAffineTransform>,
        flags: UInt32
    ) {}
    public func addBlur(radius: CGFloat, bounds: CGRect, flags: ORBBlurFlags) {}
    public func addVariableBlur(radius: CGFloat, mask: ORBFill, bounds: CGRect, flags: ORBBlurFlags) {}
    public func addVariableBlurLayer(
        layer: Self,
        alpha: Float,
        scale: CGFloat,
        radius: CGFloat,
        bounds: CGRect,
        flags: ORBBlurFlags
    ) {}
    public func addColorMatrix(_ matrix: UnsafePointer<Float>, flags: ORBColorFilterFlags) {}
    public func addColorMultiply(_ color: ORBColor, flags: ORBColorFilterFlags) {}
    public func addAlphaMultiply(_ color: ORBColor, flags: ORBColorFilterFlags) {}
    public func addAlphaMultiply(_ color: ORBColor, colorSpace: ORBColor.ColorSpace, flags: ORBColorFilterFlags) {}
    public func addHueRotation(_ radians: CGFloat, flags: ORBColorFilterFlags) {}
    public func addSaturation(_ amount: Float, flags: ORBColorFilterFlags) {}
    public func addBrightness(_ amount: Float, flags: ORBColorFilterFlags) {}
    public func addContrast(_ amount: Float, flags: ORBColorFilterFlags) {}
    public func addColorInvert(_ amount: Float, flags: ORBColorFilterFlags) {}
    public func addGrayscale(_ amount: Float, flags: ORBColorFilterFlags) {}
    public func addLuminanceToAlpha(flags: ORBColorFilterFlags) {}
    public func addAlphaThreshold(min: Float, max: Float, color: ORBColor) {}
    public func addAlphaGradient(
        stopCount count: Int,
        colors: UnsafePointer<ORBColor>,
        locations: UnsafePointer<CGFloat>,
        flags: ORBGradientFlags
    ) {}
    public func addShadow(
        radius: CGFloat,
        offset: CGSize,
        color: ORBColor,
        blendMode: ORBBlendMode,
        flags: ORBShadowFlags
    ) {}
    public func addShadow(
        radius: CGFloat,
        midpoint: Float,
        offset: CGSize,
        color: ORBColor,
        colorSpace: ORBColor.ColorSpace,
        blendMode: ORBBlendMode,
        flags: ORBShadowFlags
    ) {}
    public func addShader(_ shader: ORBShader, maxSampleOffset: CGSize, bounds: UnsafePointer<CGRect>?, flags: ORBShaderFilterFlags) {}
    public func addMonochrome(amount: Float, color: ORBColor, bias: Float, flags: ORBColorFilterFlags) {}
    public func addLuminanceCurve(_ curve: UnsafePointer<Float>, color: ORBColor, flags: ORBColorFilterFlags) {}
    public func addColorCurves(_ curves: UnsafePointer<Float>, flags: ORBColorFilterFlags) {}
}
#endif
