//
//  ORBShape.m
//  OpenRenderBox

#include <OpenRenderBox/ORBShape.h>

#if ORB_OBJC_FOUNDATION

@implementation ORBShape

- (CGRect)boundingRect {
    return CGRectNull;
}

- (BOOL)isAntialiased {
    return _renderingMode != ORBShapeRenderingModeNoAntialiasing;
}

- (void)setAntialiased:(BOOL)antialiased {
    _renderingMode = antialiased ? ORBShapeRenderingModeAntialiased : ORBShapeRenderingModeNoAntialiasing;
}

- (void)setInfinite {}

- (void)setEmpty {}

- (void)setRect:(CGRect)rect {}

- (void)setEllipseInRect:(CGRect)rect {}

- (void)setRoundedRect:(CGRect)rect cornerSize:(CGSize)cornerSize cornerStyle:(ORBPathRoundedCornerStyle)cornerStyle {}

- (void)setPath:(CGPathRef)path {}

- (void)setORBPath:(ORBPath)path transform:(CGAffineTransform)transform {}

- (void)setStrokedRect:(CGRect)rect lineWidth:(CGFloat)lineWidth {}

- (void)setStrokedCircleAtPoint:(CGPoint)point radius:(CGFloat)radius lineWidth:(CGFloat)lineWidth {}

- (void)setStrokedRoundedRect:(CGRect)rect cornerRadius:(CGFloat)cornerRadius cornerStyle:(ORBPathRoundedCornerStyle)cornerStyle lineWidth:(CGFloat)lineWidth {}

- (void)setStrokedORBPath:(ORBPath)path transform:(CGAffineTransform)transform lineWidth:(CGFloat)lineWidth lineCap:(CGLineCap)lineCap lineJoin:(CGLineJoin)lineJoin miterLimit:(CGFloat)miterLimit dashPhase:(CGFloat)dashPhase dashPattern:(const CGFloat *_Nullable)dashPattern dashCount:(NSInteger)dashCount {}

@end

#endif /* ORB_OBJC_FOUNDATION */
