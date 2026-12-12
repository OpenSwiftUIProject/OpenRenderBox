//
//  ORBShims.swift
//  OpenRenderBoxShims

#if OPENRENDERBOX_COMPATIBILITY_TEST
@_exported public import RenderBox

public typealias ORBAnimation = RBAnimation
public typealias ORBColor = RBColor
public typealias ORBDevice = RBDevice
public typealias ORBDisplayList = RBDisplayList
public typealias ORBDisplayListContents = RBDisplayListContents
public typealias ORBDisplayListInterpolator = RBDisplayListInterpolator
public typealias ORBDisplayListInterpolatorOptionKey = RBDisplayListInterpolatorOptionKey
public typealias ORBImageRenderer = RBImageRenderer
public typealias ORBImageRendererProperty = RBImageRendererProperty
public typealias ORBLayer = RBLayer
public typealias ORBLayerDelegate = RBLayerDelegate
public typealias ORBNullDevice = RBNullDevice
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
public typealias ORBTransitionEffectType = RBTransitionEffectType
public typealias ORBTransitionEvents = RBTransitionEvents
public typealias ORBTransitionEffectFlags = RBTransitionEffectFlags
public typealias ORBSymbolAnimation = RBSymbolAnimation
public typealias ORBSymbolScaleLevel = RBSymbolScaleLevel
public typealias ORBSymbolAnimator = RBSymbolAnimator
public typealias ORBSymbolAnimatorObserver = RBSymbolAnimatorObserver
public typealias ORBSymbolRenderingMode = RBSymbolRenderingMode

public let compatibilityTestEnabled = true
#else
@_exported import OpenRenderBox
@_exported import OpenRenderBoxCxx
#if canImport(ObjectiveC)
@_exported import OpenRenderBoxCxx.ObjC
#endif

public let compatibilityTestEnabled = false
#endif
