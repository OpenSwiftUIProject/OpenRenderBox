//
//  ORBFill.m
//  OpenRenderBox

#include <OpenRenderBox/ORBFill.h>

#if ORB_OBJC_FOUNDATION

@implementation ORBFill

- (void)setMeshGradientType:(uint32_t)type positions:(const float *)positions colors:(const ORBColor *)colors count:(NSUInteger)count width:(NSUInteger)width background:(ORBColor)background colorSpace:(ORBColorSpace)space flags:(uint32_t)flags {}

- (void)setShader:(ORBShader *)shader bounds:(const CGRect *_Nullable)bounds flags:(uint32_t)flags {}

- (void)setORBImage:(ORBImage)image transform:(CGAffineTransform)transform interpolation:(ORBInterpolationMode)interpolation tintColor:(ORBColor)tint flags:(uint32_t)flags {}

- (void)set9PartORBImage:(ORBImage)image transform:(CGAffineTransform)transform destinationRect:(CGRect)rect capInsets:(ORBImageCapInsets)insets repeat:(bool)repeats interpolation:(ORBInterpolationMode)interpolation tintColor:(ORBColor)tint flags:(uint32_t)flags {}

- (void)setTiledORBImage:(ORBImage)image transform:(CGAffineTransform)transform sourceRect:(CGRect)source interpolation:(ORBInterpolationMode)interpolation tintColor:(ORBColor)tint flags:(uint32_t)flags {}

- (void)setColor:(ORBColor)color {}

- (void)concat:(CGAffineTransform)transform {}

- (void)setAxialGradientStartPoint:(CGPoint)start endPoint:(CGPoint)end stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags {}

- (void)setRadialGradientCenter:(CGPoint)center startRadius:(CGFloat)start endRadius:(CGFloat)end stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags {}

- (void)setRadialGradientStartCenter:(CGPoint)start startRadius:(CGFloat)startRadius endCenter:(CGPoint)end endRadius:(CGFloat)endRadius stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags {}

- (void)setConicGradientCenter:(CGPoint)center angle:(CGFloat)angle stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags {}

- (void)setAngularGradientCenter:(CGPoint)center startAngle:(CGFloat)start endAngle:(CGFloat)end stopCount:(NSInteger)count colors:(const ORBColor *)colors colorSpace:(ORBColorSpace)space locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags {}

@end

#endif /* ORB_OBJC_FOUNDATION */
