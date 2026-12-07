//
//  ORBFill.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBColor.h>
#include <OpenRenderBox/ORBGradientFlags.h>
#include <OpenRenderBox/ORBImage.h>
#include <OpenRenderBox/ORBInterpolationMode.h>
#include <OpenRenderBox/ORBShader.h>

#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>

ORB_ASSUME_NONNULL_BEGIN

@interface ORBFill : NSObject
- (void)setMeshGradientType:(uint32_t)type positions:(const float *)positions colors:(const ORBColor *)colors count:(NSUInteger)count width:(NSUInteger)width background:(ORBColor)background colorSpace:(ORBColorSpace)space flags:(uint32_t)flags NS_SWIFT_NAME(setMesh(type:positions:colors:count:width:background:colorSpace:flags:));
- (void)setShader:(ORBShader *)shader bounds:(const CGRect *_Nullable)bounds flags:(uint32_t)flags NS_SWIFT_NAME(setShader(_:bounds:flags:));
- (void)setORBImage:(ORBImage)image transform:(CGAffineTransform)transform interpolation:(ORBInterpolationMode)interpolation tintColor:(ORBColor)tint flags:(uint32_t)flags NS_SWIFT_NAME(setImage(_:transform:interpolation:tint:flags:));
- (void)set9PartORBImage:(ORBImage)image transform:(CGAffineTransform)transform destinationRect:(CGRect)rect capInsets:(ORBImageCapInsets)insets repeat:(bool)repeats interpolation:(ORBInterpolationMode)interpolation tintColor:(ORBColor)tint flags:(uint32_t)flags NS_SWIFT_NAME(set9PartImage(_:transform:destination:insets:repeats:interpolation:tint:flags:));
- (void)setTiledORBImage:(ORBImage)image transform:(CGAffineTransform)transform sourceRect:(CGRect)source interpolation:(ORBInterpolationMode)interpolation tintColor:(ORBColor)tint flags:(uint32_t)flags NS_SWIFT_NAME(setTiledImage(_:transform:source:interpolation:tint:flags:));
- (void)setColor:(ORBColor)color;
- (void)concat:(CGAffineTransform)transform;
- (void)setAxialGradientStartPoint:(CGPoint)start endPoint:(CGPoint)end stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags NS_SWIFT_NAME(setAxial(start:end:count:colors:locations:flags:));
- (void)setRadialGradientCenter:(CGPoint)center startRadius:(CGFloat)start endRadius:(CGFloat)end stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags NS_SWIFT_NAME(setRadial(center:start:end:count:colors:locations:flags:));
- (void)setRadialGradientStartCenter:(CGPoint)start startRadius:(CGFloat)startRadius endCenter:(CGPoint)end endRadius:(CGFloat)endRadius stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags NS_SWIFT_NAME(setRadial(start:startRadius:end:endRadius:count:colors:locations:flags:));
- (void)setConicGradientCenter:(CGPoint)center angle:(CGFloat)angle stopCount:(NSInteger)count colors:(const ORBColor *)colors locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags NS_SWIFT_NAME(setConic(center:angle:count:colors:locations:flags:));
- (void)setAngularGradientCenter:(CGPoint)center startAngle:(CGFloat)start endAngle:(CGFloat)end stopCount:(NSInteger)count colors:(const ORBColor *)colors colorSpace:(ORBColorSpace)space locations:(const CGFloat *_Nullable)locations flags:(ORBGradientFlags)flags NS_SWIFT_NAME(setAngular(center:start:end:count:colors:colorSpace:locations:flags:));
@end

ORB_ASSUME_NONNULL_END
#endif
