//
//  ORBShims.swift
//  OpenRenderBoxShims

/// A type that identifies the underlying RenderBox implementation vendor.
///
/// Use ``renderBoxVendor`` to check which vendor is active at runtime.
public struct RenderBoxVendor: RawRepresentable, CaseIterable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    /// OpenRenderBox — the open source implementation by OpenSwiftUIProject.
    public static let orb = RenderBoxVendor(rawValue: "org.OpenSwiftUIProject.OpenRenderBox")

    /// Apple's private RenderBox framework.
    public static let rb = RenderBoxVendor(rawValue: "com.apple.RenderBox")

    public static var allCases: [RenderBoxVendor] { [.orb, .rb] }
}

#if OPENRENDERBOX_RENDERBOX
@_exported public import RenderBox

public typealias ORBAnimation = RBAnimation
public typealias ORBBlendMode = RBBlendMode
public typealias ORBBlurFlags = RBBlurFlags
public typealias ORBColor = RBColor
public typealias ORBColorFilterFlags = RBColorFilterFlags
public typealias ORBDecoderDelegate = RBDecoderDelegate
public let ORBDecoderCreateCGFontWithData = RBDecoderCreateCGFontWithData
public typealias ORBDevice = RBDevice
public typealias ORBDisplayList = RBDisplayList
public typealias ORBDisplayListContents = RBDisplayListContents
public typealias ORBDisplayListInterpolator = RBDisplayListInterpolator
public typealias ORBDisplayListInterpolatorOptionKey = RBDisplayListInterpolatorOptionKey
public typealias ORBDisplayListPredicate = RBDisplayListPredicate
public typealias ORBDisplayListRenderKey = RBDisplayListRenderKey
public typealias ORBDisplayListTransform = RBDisplayListTransform
public typealias ORBDrawingState = RBDrawingState
public typealias ORBEncoderDelegate = RBEncoderDelegate
public typealias ORBEncoderSet = RBEncoderSet
public typealias ORBFill = RBFill
public typealias ORBImage = RBImage
public typealias ORBImageType = RBImageType
public typealias ORBInterpolationMode = RBInterpolationMode
public typealias ORBGradientFlags = RBGradientFlags
public typealias ORBImageCapInsets = RBImageCapInsets
public typealias ORBImageRenderer = RBImageRenderer
public typealias ORBImageRendererProperty = RBImageRendererProperty
public typealias ORBLayer = RBLayer
public typealias ORBLayerDelegate = RBLayerDelegate
public typealias ORBLayerFlags = RBLayerFlags
public typealias ORBMeshGradientFlags = RBMeshGradientFlags
public typealias ORBNullDevice = RBNullDevice
public typealias ORBShader = RBShader
public typealias ORBShaderFillFlags = RBShaderFillFlags
public typealias ORBShaderFilterFlags = RBShaderFilterFlags
public typealias ORBShaderLibrary = RBShaderLibrary
public typealias ORBShadowFlags = RBShadowFlags
public typealias ORBShape = RBShape
public typealias ORBShapeRenderingMode = RBShapeRenderingMode
public let ORBArchiveDelegate = RBArchiveDelegate
public let __ORBPathElementArgumentCount = __RBPathElementArgumentCount
public typealias ORBPath = RBPath
public typealias ORBPathApplyCallback = RBPathApplyCallback
public typealias ORBPathApplierCallback = RBPathApplierCallback
public typealias ORBPathLineApplyCallback = RBPathLineApplyCallback
public typealias ORBPathLineElement = RBPathLineElement
public typealias ORBPathApplyShapeCallback = RBPathApplyShapeCallback
public typealias ORBPathFixedRoundedRectShape = RBPathFixedRoundedRectShape
public typealias ORBPathLineShape = RBPathLineShape
public typealias ORBPathNestedShape = RBPathNestedShape
public typealias ORBPathRectShape = RBPathRectShape
public typealias ORBPathShape = RBPathShape
public typealias ORBPathShapeType = RBPathShapeType
public typealias ORBPathStrokedShape = RBPathStrokedShape
public typealias ORBPathStrokeStyle = RBPathStrokeStyle
public typealias ORBPathTrimmedShape = RBPathTrimmedShape
public typealias ORBPathUnevenRoundedRectShape = RBPathUnevenRoundedRectShape
public typealias ORBUUID = RBUUID
public typealias ORBTransition = RBTransition
public typealias ORBTransitionEffect = RBTransitionEffect
public typealias ORBTransitionMethod = RBTransitionMethod
public typealias ORBTransitionEvents = RBTransitionEvents
public typealias ORBTransitionEffectFlags = RBTransitionEffectFlags
public typealias ORBTransitionEffectType = RBTransitionEffectType
public typealias ORBSymbolAnimation = RBSymbolAnimation
public typealias ORBSymbolScaleLevel = RBSymbolScaleLevel
public typealias ORBSymbolAnimator = RBSymbolAnimator
public typealias ORBSymbolAnimatorObserver = RBSymbolAnimatorObserver
public typealias ORBSymbolRenderingMode = RBSymbolRenderingMode
public typealias ORBSymbolUpdate = RBSymbolUpdate
public typealias ORBSymbolUpdateFlags = RBSymbolUpdateFlags
public typealias ORBSymbolUpdateLayer = RBSymbolUpdateLayer
public typealias ORBSymbolUpdateLayerFlags = RBSymbolUpdateLayerFlags
public typealias ORBSymbolStyle = RBSymbolStyle

public let renderBoxVendor = RenderBoxVendor.rb
#else
@_exported public import OpenRenderBox

public let renderBoxVendor = RenderBoxVendor.orb
#endif
