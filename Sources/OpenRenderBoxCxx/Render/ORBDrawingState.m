//
//  ORBDrawingState.m
//  OpenRenderBox

#include <OpenRenderBox/ORBDrawingState.h>

#if ORB_OBJC_FOUNDATION

#include <OpenRenderBox/ORBDisplayList.h>
#include <stdlib.h>
#include <string.h>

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

uint32_t ORBDrawingStateGetIdentifier(ORBDrawingState state) {
    return 0;
}

void ORBDrawingStateSetIdentifier(ORBDrawingState state, uint32_t identifier, NSUUID *ns) {}

ORBUUID ORBDrawingStateGetIdentifierNamespace2(ORBDrawingState state) {
    ORBUUID uuid;
    memset(&uuid, 0, sizeof(uuid));
    return uuid;
}

void ORBDrawingStateSetIdentifier2(ORBDrawingState state, uint32_t identifier, ORBUUID ns) {}

void ORBDrawingStateSetTransition(ORBDrawingState state, ORBTransition *transition) {}

void ORBDrawingStateSetAttribute(ORBDrawingState state, id value, uint32_t attribute) {}

void ORBDrawingStateAddAnimationStyle(ORBDrawingState state, ORBAnimation *animation, ORBUUID id) {}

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

void ORBDrawingStateClipShape(ORBDrawingState state, ORBShape *shape, uint32_t mode) {
    ORBDrawingStateClipShape2(state, shape, 1.0f, mode);
}

void ORBDrawingStateClipShape2(ORBDrawingState state, ORBShape *shape, float alpha, uint32_t mode) {}

void ORBDrawingStateDrawShape(ORBDrawingState state, ORBShape *shape, ORBFill *fill, float alpha, ORBBlendMode mode) {}

void ORBDrawingStateDrawDisplayList(ORBDrawingState state, id<ORBDisplayListContents> contents) {
    ORBDrawingStateDrawDisplayList2(state, contents, 1.0f);
}

void ORBDrawingStateDrawDisplayList2(ORBDrawingState state, id<ORBDisplayListContents> contents, float alpha) {}

ORBDrawingState ORBDrawingStateBeginLayer(ORBDrawingState state, ORBLayerFlags flags) {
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

void ORBDrawingStateAddPredicateStyle(ORBDrawingState state, ORBDisplayListPredicate *predicate) {}

void ORBDrawingStateAddTransformStyle(ORBDrawingState state, ORBDisplayListTransform *transform) {}

void ORBDrawingStateAddProjectionStyle(ORBDrawingState state, const float *matrix) {}

void ORBDrawingStateAddAffineTransformStyle(ORBDrawingState state, const CGAffineTransform *transform) {}

void ORBDrawingStateAddRotationStyle(ORBDrawingState state, CGFloat angle, CGPoint anchor) {}

void ORBDrawingStateAddRotation3DStyle(ORBDrawingState state, CGFloat angle, float axisX, float axisY, float axisZ, float anchorX, float anchorY, float anchorZ, CGFloat perspective, CGFloat flipWidth) {}

void ORBDrawingStateAddPathProjectionStyle(ORBDrawingState state, CGPoint startPoint, CGPoint endPoint, ORBPath path, const CGAffineTransform *transform, uint32_t flags) {}

void ORBDrawingStateAddBlurFilter(ORBDrawingState state, CGFloat radius, CGRect bounds, ORBBlurFlags flags) {}

void ORBDrawingStateAddVariableBlurFilter(ORBDrawingState state, CGFloat radius, ORBFill *mask, CGRect bounds, ORBBlurFlags flags) {}

void ORBDrawingStateAddVariableBlurLayer(ORBDrawingState state, ORBDrawingState layer, float alpha, CGFloat scale, CGFloat radius, CGRect bounds, ORBBlurFlags flags) {}

void ORBDrawingStateAddColorMatrixFilter(ORBDrawingState state, const float *matrix, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddColorMultiplyFilter(ORBDrawingState state, ORBColor color, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddAlphaMultiplyFilter(ORBDrawingState state, ORBColor color, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddAlphaMultiplyFilter2(ORBDrawingState state, ORBColor color, ORBColorSpace colorSpace, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddHueRotationFilter(ORBDrawingState state, CGFloat radians, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddSaturationFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddBrightnessFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddContrastFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddColorInvertFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddGrayscaleFilter(ORBDrawingState state, float amount, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddLuminanceToAlphaFilter(ORBDrawingState state, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddAlphaThresholdFilter(ORBDrawingState state, float minimum, float maximum, ORBColor color) {}

void ORBDrawingStateAddAlphaGradientFilter(ORBDrawingState state, NSInteger count, const ORBColor *colors, const CGFloat *locations, ORBGradientFlags flags) {}

void ORBDrawingStateAddShadowStyle(ORBDrawingState state, CGFloat radius, CGSize offset, ORBColor color, ORBBlendMode blend, ORBShadowFlags flags) {}

void ORBDrawingStateAddShadowStyle3(ORBDrawingState state, CGFloat radius, float midpoint, CGSize offset, ORBColor color, ORBColorSpace space, ORBBlendMode blend, ORBShadowFlags flags) {}

void ORBDrawingStateAddShaderFilter(ORBDrawingState state, ORBShader *shader, CGSize maxSampleOffset, const CGRect *_Nullable bounds, ORBShaderFilterFlags flags) {}

void ORBDrawingStateAddColorMonochromeFilter(ORBDrawingState state, float amount, ORBColor color, float bias, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddLuminanceCurveFilter(ORBDrawingState state, const float *curve, ORBColor color, ORBColorFilterFlags flags) {}

void ORBDrawingStateAddRGBACurvesFilter(ORBDrawingState state, const float *curves, ORBColorFilterFlags flags) {}

#endif /* ORB_OBJC_FOUNDATION */
