//
//  ORBDrawingState.m
//  OpenRenderBox

#include <OpenRenderBox/ORBDrawingState.h>

#if ORB_OBJC_FOUNDATION

#include <OpenRenderBox/ORBDisplayList.h>
#include <stdlib.h>

ORBDrawingState ORBDrawingStateInit(ORBDrawingState source) {
    CFRetain(source);
    return source;
}

void ORBDrawingStateDestroy(ORBDrawingState state) {
    CFRelease(state);
}

ORBDisplayList *ORBDrawingStateGetDisplayList(ORBDrawingState state) {
    return (__bridge ORBDisplayList *)(void *)state;
}

ORBColorSpace ORBDrawingStateGetDefaultColorSpace(ORBDrawingState state) {
    return ORBDrawingStateGetDisplayList(state).defaultColorSpace;
}

CGAffineTransform ORBDrawingStateGetCTM(ORBDrawingState state) {
    return CGAffineTransformIdentity;
}

void ORBDrawingStateSetCTM(ORBDrawingState state, CGAffineTransform transform) {}

void ORBDrawingStateConcatCTM(ORBDrawingState state, CGAffineTransform transform) {}

void ORBDrawingStateTranslateCTM(ORBDrawingState state, CGFloat x, CGFloat y) {}

void ORBDrawingStateScaleCTM(ORBDrawingState state, CGFloat x, CGFloat y) {}

void ORBDrawingStateRotateCTM(ORBDrawingState state, CGFloat radians) {}

CGRect ORBDrawingStateGetClipBoundingBox(ORBDrawingState state) {
    return CGRectNull;
}

void ORBDrawingStateClipShape2(ORBDrawingState state, ORBShape *shape, float alpha, uint32_t mode) {}

void ORBDrawingStateDrawShape(ORBDrawingState state, ORBShape *shape, ORBFill *fill, float alpha, ORBBlendMode mode) {}

void ORBDrawingStateDrawDisplayList2(ORBDrawingState state, id<ORBDisplayListContents> contents, float alpha) {}

ORBDrawingState ORBDrawingStateBeginLayer(ORBDrawingState state, uint32_t flags) {
    return state;
}

void ORBDrawingStateDrawLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, ORBBlendMode mode) {}

void ORBDrawingStateClipLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, uint32_t mode) {}

ORBDrawingState _Nullable ORBDrawingStateFromCGContext(CGContextRef context, float *alpha, ORBBlendMode *blendMode) {
    return NULL;
}

CGContextRef ORBDrawingStateBeginCGContext(ORBDrawingState state, float alpha, uint32_t flags) {
    // Give the callback a valid context with an empty clip.
    CGContextRef context = CGBitmapContextCreate(NULL, 1, 1, 8, 1, NULL, (CGBitmapInfo)kCGImageAlphaOnly);
    if (!context) {
        abort();
    }
    CGContextClipToRect(context, CGRectZero);
    return (CGContextRef)CFAutorelease(context);
}

void ORBDrawingStateEndCGContext(ORBDrawingState state) {}

void ORBDrawingStateAddProjectionStyle(ORBDrawingState state, const float *matrix) {}

void ORBDrawingStateAddBlurFilter(ORBDrawingState state, CGFloat radius, CGRect bounds, uint32_t flags) {}

void ORBDrawingStateAddVariableBlurFilter(ORBDrawingState state, CGFloat radius, ORBFill *mask, CGRect bounds, uint32_t flags) {}

void ORBDrawingStateAddColorMatrixFilter(ORBDrawingState state, const float *matrix, uint32_t flags) {}

void ORBDrawingStateAddColorMultiplyFilter(ORBDrawingState state, ORBColor color, uint32_t flags) {}

void ORBDrawingStateAddHueRotationFilter(ORBDrawingState state, CGFloat radians, uint32_t flags) {}

void ORBDrawingStateAddSaturationFilter(ORBDrawingState state, float amount, uint32_t flags) {}

void ORBDrawingStateAddBrightnessFilter(ORBDrawingState state, float amount, uint32_t flags) {}

void ORBDrawingStateAddContrastFilter(ORBDrawingState state, float amount, uint32_t flags) {}

void ORBDrawingStateAddColorInvertFilter(ORBDrawingState state, float amount, uint32_t flags) {}

void ORBDrawingStateAddGrayscaleFilter(ORBDrawingState state, float amount, uint32_t flags) {}

void ORBDrawingStateAddLuminanceToAlphaFilter(ORBDrawingState state, uint32_t flags) {}

void ORBDrawingStateAddAlphaThresholdFilter(ORBDrawingState state, float minimum, float maximum, ORBColor color) {}

void ORBDrawingStateAddShadowStyle3(ORBDrawingState state, CGFloat radius, float midpoint, CGSize offset, ORBColor color, ORBColorSpace space, ORBBlendMode blend, uint32_t flags) {}

void ORBDrawingStateAddShaderFilter(ORBDrawingState state, ORBShader *shader, CGSize maxSampleOffset, const CGRect *_Nullable bounds, uint32_t flags) {}

void ORBDrawingStateAddColorMonochromeFilter(ORBDrawingState state, float amount, ORBColor color, float bias, uint32_t flags) {}

void ORBDrawingStateAddLuminanceCurveFilter(ORBDrawingState state, const float *curve, ORBColor color, uint32_t flags) {}

void ORBDrawingStateAddRGBACurvesFilter(ORBDrawingState state, const float *curves, uint32_t flags) {}

#endif /* ORB_OBJC_FOUNDATION */
