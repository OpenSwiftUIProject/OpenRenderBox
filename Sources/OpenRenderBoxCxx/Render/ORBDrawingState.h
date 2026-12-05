//
//  ORBDrawingState.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>
#include <OpenRenderBox/ORBBlendMode.h>
#include <OpenRenderBox/ORBColor.h>

#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#endif

ORB_ASSUME_NONNULL_BEGIN

typedef struct _ORBDrawingState *ORBDrawingState ORB_SWIFT_STRUCT;

#if ORB_OBJC_FOUNDATION
@class ORBDisplayList, ORBFill, ORBShader, ORBShape;
@protocol ORBDisplayListContents;

ORB_EXTERN_C_BEGIN

ORB_EXPORT ORBDrawingState ORBDrawingStateInit(ORBDrawingState source) ORB_SWIFT_NAME(ORBDrawingState.copy(self:));
ORB_EXPORT void ORBDrawingStateDestroy(ORBDrawingState state) ORB_SWIFT_NAME(ORBDrawingState.destroy(self:));
ORB_EXPORT ORBDisplayList *ORBDrawingStateGetDisplayList(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.displayList(self:));
ORB_EXPORT ORBColorSpace ORBDrawingStateGetDefaultColorSpace(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.defaultColorSpace(self:));

ORB_EXPORT CGAffineTransform ORBDrawingStateGetCTM(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.ctm(self:));
ORB_EXPORT void ORBDrawingStateSetCTM(ORBDrawingState state, CGAffineTransform transform) ORB_SWIFT_NAME(setter:ORBDrawingState.ctm(self:newValue:));
ORB_EXPORT void ORBDrawingStateConcatCTM(ORBDrawingState state, CGAffineTransform transform) ORB_SWIFT_NAME(ORBDrawingState.concatenate(self:_:));
ORB_EXPORT void ORBDrawingStateTranslateCTM(ORBDrawingState state, CGFloat x, CGFloat y) ORB_SWIFT_NAME(ORBDrawingState.translate(self:x:y:));
ORB_EXPORT void ORBDrawingStateScaleCTM(ORBDrawingState state, CGFloat x, CGFloat y) ORB_SWIFT_NAME(ORBDrawingState.scale(self:x:y:));
ORB_EXPORT void ORBDrawingStateRotateCTM(ORBDrawingState state, CGFloat radians) ORB_SWIFT_NAME(ORBDrawingState.rotate(self:by:));
ORB_EXPORT CGRect ORBDrawingStateGetClipBoundingBox(ORBDrawingState state) ORB_SWIFT_NAME(getter:ORBDrawingState.clipBoundingBox(self:));
ORB_EXPORT void ORBDrawingStateClipShape2(ORBDrawingState state, ORBShape *shape, float alpha, uint32_t mode) ORB_SWIFT_NAME(ORBDrawingState.clip(self:shape:alpha:mode:));
ORB_EXPORT void ORBDrawingStateDrawShape(ORBDrawingState state, ORBShape *shape, ORBFill *fill, float alpha, ORBBlendMode mode) ORB_SWIFT_NAME(ORBDrawingState.draw(self:shape:fill:alpha:blendMode:));
ORB_EXPORT void ORBDrawingStateDrawDisplayList2(ORBDrawingState state, id<ORBDisplayListContents> contents, float alpha) ORB_SWIFT_NAME(ORBDrawingState.draw(self:contents:alpha:));

ORB_EXPORT ORBDrawingState ORBDrawingStateBeginLayer(ORBDrawingState state, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.beginLayer(self:flags:));
ORB_EXPORT void ORBDrawingStateDrawLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, ORBBlendMode mode) ORB_SWIFT_NAME(ORBDrawingState.draw(self:layer:alpha:blendMode:));
ORB_EXPORT void ORBDrawingStateClipLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, uint32_t mode) ORB_SWIFT_NAME(ORBDrawingState.clip(self:layer:alpha:mode:));
ORB_EXPORT ORBDrawingState _Nullable ORBDrawingStateFromCGContext(CGContextRef context, float *alpha, ORBBlendMode *blendMode) ORB_SWIFT_NAME(ORBDrawingState.from(_:alpha:blendMode:));
ORB_EXPORT CGContextRef ORBDrawingStateBeginCGContext(ORBDrawingState state, float alpha, uint32_t flags) CF_RETURNS_NOT_RETAINED ORB_SWIFT_NAME(ORBDrawingState.beginCGContext(self:alpha:flags:));
ORB_EXPORT void ORBDrawingStateEndCGContext(ORBDrawingState state) ORB_SWIFT_NAME(ORBDrawingState.endCGContext(self:));

ORB_EXPORT void ORBDrawingStateAddProjectionStyle(ORBDrawingState state, const float *matrix) ORB_SWIFT_NAME(ORBDrawingState.addProjection(self:_:));
ORB_EXPORT void ORBDrawingStateAddBlurFilter(ORBDrawingState state, CGFloat radius, CGRect bounds, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addBlur(self:radius:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddVariableBlurFilter(ORBDrawingState state, CGFloat radius, ORBFill *mask, CGRect bounds, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addVariableBlur(self:radius:mask:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddColorMatrixFilter(ORBDrawingState state, const float *matrix, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addColorMatrix(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddColorMultiplyFilter(ORBDrawingState state, ORBColor color, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addColorMultiply(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddHueRotationFilter(ORBDrawingState state, CGFloat radians, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addHueRotation(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddSaturationFilter(ORBDrawingState state, float amount, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addSaturation(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddBrightnessFilter(ORBDrawingState state, float amount, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addBrightness(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddContrastFilter(ORBDrawingState state, float amount, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addContrast(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddColorInvertFilter(ORBDrawingState state, float amount, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addColorInvert(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddGrayscaleFilter(ORBDrawingState state, float amount, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addGrayscale(self:_:flags:));
ORB_EXPORT void ORBDrawingStateAddLuminanceToAlphaFilter(ORBDrawingState state, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addLuminanceToAlpha(self:flags:));
ORB_EXPORT void ORBDrawingStateAddAlphaThresholdFilter(ORBDrawingState state, float minimum, float maximum, ORBColor color) ORB_SWIFT_NAME(ORBDrawingState.addAlphaThreshold(self:min:max:color:));
ORB_EXPORT void ORBDrawingStateAddShadowStyle3(ORBDrawingState state, CGFloat radius, float midpoint, CGSize offset, ORBColor color, ORBColorSpace space, ORBBlendMode blend, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addShadow(self:radius:midpoint:offset:color:colorSpace:blendMode:flags:));

ORB_EXPORT void ORBDrawingStateAddShaderFilter(ORBDrawingState state, ORBShader *shader, CGSize maxSampleOffset, const CGRect *_Nullable bounds, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addShader(self:_:maxSampleOffset:bounds:flags:));
ORB_EXPORT void ORBDrawingStateAddColorMonochromeFilter(ORBDrawingState state, float amount, ORBColor color, float bias, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addMonochrome(self:amount:color:bias:flags:));
ORB_EXPORT void ORBDrawingStateAddLuminanceCurveFilter(ORBDrawingState state, const float *curve, ORBColor color, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addLuminanceCurve(self:_:color:flags:));
ORB_EXPORT void ORBDrawingStateAddRGBACurvesFilter(ORBDrawingState state, const float *curves, uint32_t flags) ORB_SWIFT_NAME(ORBDrawingState.addColorCurves(self:_:flags:));

ORB_EXTERN_C_END
#endif

ORB_ASSUME_NONNULL_END
