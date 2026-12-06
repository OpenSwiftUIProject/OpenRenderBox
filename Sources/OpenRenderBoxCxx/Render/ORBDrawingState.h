//
//  ORBDrawingState.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>
#include <OpenRenderBox/ORBBlendMode.h>
#include <OpenRenderBox/ORBBlurFlags.h>
#include <OpenRenderBox/ORBColor.h>
#include <OpenRenderBox/ORBColorFilterFlags.h>
#include <OpenRenderBox/ORBGradientFlags.h>
#include <OpenRenderBox/ORBLayerFlags.h>
#include <OpenRenderBox/ORBPath.h>
#include <OpenRenderBox/ORBShaderFlags.h>
#include <OpenRenderBox/ORBShadowFlags.h>
#include <OpenRenderBox/ORBUUID.h>

#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>
#endif

ORB_ASSUME_NONNULL_BEGIN

typedef struct _ORBDrawingState *ORBDrawingState ORB_SWIFT_STRUCT;

#if ORB_OBJC_FOUNDATION
@class ORBAnimation, ORBDisplayList, ORBDisplayListPredicate, ORBDisplayListTransform, ORBFill, ORBShader, ORBShape, ORBTransition;
@protocol ORBDisplayListContents;

ORB_EXTERN_C_BEGIN

ORB_EXPORT ORBDrawingState ORBDrawingStateInit(ORBDrawingState source) ORB_SWIFT_NAME(ORBDrawingState.copy(self:));
ORB_EXPORT void ORBDrawingStateDestroy(ORBDrawingState state) ORB_SWIFT_NAME(ORBDrawingState.destroy(self:));
ORB_EXPORT ORBDisplayList *ORBDrawingStateGetDisplayList(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.displayList(self:));
ORB_EXPORT ORBColorSpace ORBDrawingStateGetDefaultColorSpace(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.defaultColorSpace(self:));

ORB_EXPORT uint32_t ORBDrawingStateGetIdentifier(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.identifier(self:));
ORB_EXPORT void ORBDrawingStateSetIdentifier(ORBDrawingState state, uint32_t identifier, NSUUID *_Nullable ns) ORB_SWIFT_NAME(ORBDrawingState.setIdentifier(self:_:namespace:));
ORB_EXPORT ORBUUID ORBDrawingStateGetIdentifierNamespace2(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.identifierNamespace(self:));
ORB_EXPORT void ORBDrawingStateSetIdentifier2(ORBDrawingState state, uint32_t identifier, ORBUUID ns) ORB_SWIFT_NAME(ORBDrawingState.setIdentifier(self:_:in:));
ORB_EXPORT void ORBDrawingStateSetTransition(ORBDrawingState state, ORBTransition *_Nullable transition) ORB_SWIFT_NAME(ORBDrawingState.setTransition(self:_:));
ORB_EXPORT void ORBDrawingStateSetAttribute(ORBDrawingState state, id value, uint32_t attribute) ORB_SWIFT_NAME(ORBDrawingState.setAttribute(self:_:forKey:));
ORB_EXPORT void ORBDrawingStateAddAnimationStyle(ORBDrawingState state, ORBAnimation *_Nullable animation, ORBUUID id) ORB_SWIFT_NAME(ORBDrawingState.addAnimation(self:_:id:));

ORB_EXPORT CGAffineTransform ORBDrawingStateGetCTM(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.ctm(self:));
ORB_EXPORT void ORBDrawingStateSetCTM(ORBDrawingState state, CGAffineTransform transform) ORB_SWIFT_NAME(setter:ORBDrawingState.ctm(self:newValue:));
ORB_EXPORT void ORBDrawingStateConcatCTM(ORBDrawingState state, CGAffineTransform transform) ORB_SWIFT_NAME(ORBDrawingState.concatenate(self:_:));
ORB_EXPORT void ORBDrawingStateTranslateCTM(ORBDrawingState state, CGFloat x, CGFloat y) ORB_SWIFT_NAME(ORBDrawingState.translate(self:x:y:));
ORB_EXPORT void ORBDrawingStateScaleCTM(ORBDrawingState state, CGFloat x, CGFloat y) ORB_SWIFT_NAME(ORBDrawingState.scale(self:x:y:));
ORB_EXPORT void ORBDrawingStateRotateCTM(ORBDrawingState state, CGFloat radians) ORB_SWIFT_NAME(ORBDrawingState.rotate(self:by:));
ORB_EXPORT CGRect ORBDrawingStateGetClipBoundingBox(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.clipBoundingBox(self:));
ORB_EXPORT void ORBDrawingStateClipShape(ORBDrawingState state, ORBShape *shape, uint32_t mode) ORB_SWIFT_NAME(ORBDrawingState.clip(self:shape:mode:));
ORB_EXPORT void ORBDrawingStateClipShape2(ORBDrawingState state, ORBShape *shape, float alpha, uint32_t mode) ORB_SWIFT_NAME(ORBDrawingState.clip(self:shape:alpha:mode:));
ORB_EXPORT void ORBDrawingStateDrawShape(ORBDrawingState state, ORBShape *shape, ORBFill *fill, float alpha, ORBBlendMode mode) ORB_SWIFT_NAME(ORBDrawingState.draw(self:shape:fill:alpha:blendMode:));
ORB_EXPORT void ORBDrawingStateDrawDisplayList(ORBDrawingState state, id<ORBDisplayListContents> contents) ORB_SWIFT_NAME(ORBDrawingState.draw(self:contents:));
ORB_EXPORT void ORBDrawingStateDrawDisplayList2(ORBDrawingState state, id<ORBDisplayListContents> contents, float alpha) ORB_SWIFT_NAME(ORBDrawingState.draw(self:contents:alpha:));

ORB_EXPORT ORBDrawingState ORBDrawingStateBeginLayer(ORBDrawingState state, ORBLayerFlags flags) ORB_SWIFT_NAME(ORBDrawingState.beginLayer(self:flags:));
ORB_EXPORT void ORBDrawingStateDrawLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, ORBBlendMode mode) ORB_SWIFT_NAME(ORBDrawingState.draw(self:layer:alpha:blendMode:));
ORB_EXPORT void ORBDrawingStateClipLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, uint32_t mode) ORB_SWIFT_NAME(ORBDrawingState.clip(self:layer:alpha:mode:));
ORB_EXPORT ORBDrawingState _Nullable ORBDrawingStateFromCGContext(CGContextRef context, float *alpha, ORBBlendMode *blendMode) ORB_SWIFT_NAME(ORBDrawingState.from(_:alpha:blendMode:));
ORB_EXPORT CGContextRef ORBDrawingStateBeginCGContext(ORBDrawingState state, float alpha, uint32_t flags) CF_RETURNS_NOT_RETAINED ORB_SWIFT_NAME(ORBDrawingState.beginCGContext(self:alpha:flags:));
ORB_EXPORT void ORBDrawingStateEndCGContext(ORBDrawingState state) ORB_SWIFT_NAME(ORBDrawingState.endCGContext(self:));

ORB_EXPORT void ORBDrawingStateAddPredicateStyle(ORBDrawingState state, ORBDisplayListPredicate *predicate) ORB_SWIFT_NAME(ORBDrawingState.addPredicate(self:_:));
ORB_EXPORT void ORBDrawingStateAddTransformStyle(ORBDrawingState state, ORBDisplayListTransform *transform) ORB_SWIFT_NAME(ORBDrawingState.addTransform(self:_:));
ORB_EXPORT void ORBDrawingStateAddProjectionStyle(ORBDrawingState state, const float *matrix) ORB_SWIFT_NAME(ORBDrawingState.addProjection(self:_:));
ORB_EXPORT void ORBDrawingStateAddAffineTransformStyle(ORBDrawingState state, const CGAffineTransform *transform) ORB_SWIFT_NAME(ORBDrawingState.addAffineTransform(self:_:));
ORB_EXPORT void ORBDrawingStateAddRotationStyle(ORBDrawingState state, CGFloat angle, CGPoint anchor) ORB_SWIFT_NAME(ORBDrawingState.addRotation(self:angle:anchor:));
ORB_EXPORT void ORBDrawingStateAddRotation3DStyle(ORBDrawingState state, CGFloat angle, float axisX, float axisY, float axisZ, float anchorX, float anchorY, float anchorZ, CGFloat perspective, CGFloat flipWidth) ORB_SWIFT_NAME(ORBDrawingState.addRotation3D(self:angle:axisX:axisY:axisZ:anchorX:anchorY:anchorZ:perspective:flipWidth:));
ORB_EXPORT void ORBDrawingStateAddPathProjectionStyle(ORBDrawingState state, CGPoint startPoint, CGPoint endPoint, ORBPath path, const CGAffineTransform *transform, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addPathProjection(self:startPoint:endPoint:path:transform:flags:));
ORB_EXPORT void ORBDrawingStateAddBlurFilter(ORBDrawingState state, CGFloat radius, CGRect bounds, ORBBlurFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addBlur(self:radius:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddVariableBlurFilter(ORBDrawingState state, CGFloat radius, ORBFill *mask, CGRect bounds, ORBBlurFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addVariableBlur(self:radius:mask:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddVariableBlurLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, CGFloat scale, CGFloat radius, CGRect bounds, ORBBlurFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addVariableBlurLayer(self:layer:alpha:scale:radius:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddColorMatrixFilter(ORBDrawingState state, const float *matrix, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addColorMatrix(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddColorMultiplyFilter(ORBDrawingState state, ORBColor color, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addColorMultiply(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddAlphaMultiplyFilter(ORBDrawingState state, ORBColor color, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addAlphaMultiply(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddAlphaMultiplyFilter2(ORBDrawingState state, ORBColor color, ORBColorSpace colorSpace, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addAlphaMultiply(self:_:colorSpace:flags:));
ORB_EXPORT void ORBDrawingStateAddHueRotationFilter(ORBDrawingState state, CGFloat radians, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addHueRotation(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddSaturationFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addSaturation(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddBrightnessFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addBrightness(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddContrastFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addContrast(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddColorInvertFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addColorInvert(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddGrayscaleFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addGrayscale(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddLuminanceToAlphaFilter(ORBDrawingState state, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addLuminanceToAlpha(self:flags:));
ORB_EXPORT void ORBDrawingStateAddAlphaThresholdFilter(ORBDrawingState state, float minimum, float maximum, ORBColor color) ORB_SWIFT_NAME(ORBDrawingState.addAlphaThreshold(self:min:max:color:));
ORB_EXPORT void ORBDrawingStateAddAlphaGradientFilter(ORBDrawingState state, NSInteger count, const ORBColor *colors, const CGFloat *locations, ORBGradientFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addAlphaGradient(self:stopCount:colors:locations:flags:));
ORB_EXPORT void ORBDrawingStateAddShadowStyle(ORBDrawingState state, CGFloat radius, CGSize offset, ORBColor color, ORBBlendMode blend, ORBShadowFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addShadow(self:radius:offset:color:blendMode:flags:));
ORB_EXPORT void ORBDrawingStateAddShadowStyle3(ORBDrawingState state, CGFloat radius, float midpoint, CGSize offset, ORBColor color, ORBColorSpace space, ORBBlendMode blend, ORBShadowFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addShadow(self:radius:midpoint:offset:color:colorSpace:blendMode:flags:));

ORB_EXPORT void ORBDrawingStateAddShaderFilter(ORBDrawingState state, ORBShader *shader, CGSize maxSampleOffset, const CGRect *_Nullable bounds, ORBShaderFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addShader(self:_:maxSampleOffset:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddColorMonochromeFilter(ORBDrawingState state, float amount, ORBColor color, float bias, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addMonochrome(self:amount:color:bias:flags:));
ORB_EXPORT void ORBDrawingStateAddLuminanceCurveFilter(ORBDrawingState state, const float *curve, ORBColor color, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addLuminanceCurve(self:_:color:flags:));
ORB_EXPORT void ORBDrawingStateAddRGBACurvesFilter(ORBDrawingState state, const float *curves, ORBColorFilterFlags flags) ORB_SWIFT_NAME(ORBDrawingState.addColorCurves(self:_:flags:));

ORB_EXTERN_C_END
#endif

ORB_ASSUME_NONNULL_END
