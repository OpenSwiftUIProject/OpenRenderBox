//
//  ORBShape.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>
#include <OpenRenderBox/ORBPath.h>
#include <OpenRenderBox/ORBShapeRenderingMode.h>

#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>

ORB_ASSUME_NONNULL_BEGIN

@interface ORBShape : NSObject
@property (nonatomic, readonly) CGRect boundingRect;
@property (nonatomic) BOOL EOFill NS_SWIFT_NAME(eoFill);
@property (nonatomic, getter=isAntialiased) BOOL antialiased;
@property (nonatomic) ORBShapeRenderingMode renderingMode;
@property (nonatomic) CGFloat renderingModeArgument;
- (void)setInfinite;
- (void)setEmpty;
- (void)setRect:(CGRect)rect;
- (void)setEllipseInRect:(CGRect)rect NS_SWIFT_NAME(setEllipse(in:));
- (void)setRoundedRect:(CGRect)rect cornerSize:(CGSize)cornerSize cornerStyle:(ORBPathRoundedCornerStyle)cornerStyle;
- (void)setPath:(CGPathRef)path;
- (void)setORBPath:(ORBPath)path transform:(CGAffineTransform)transform NS_SWIFT_NAME(setPath(_:transform:));
- (void)setStrokedRect:(CGRect)rect lineWidth:(CGFloat)lineWidth;
- (void)setStrokedCircleAtPoint:(CGPoint)point radius:(CGFloat)radius lineWidth:(CGFloat)lineWidth NS_SWIFT_NAME(setStrokedCircle(at:radius:lineWidth:));
- (void)setStrokedRoundedRect:(CGRect)rect cornerRadius:(CGFloat)cornerRadius cornerStyle:(ORBPathRoundedCornerStyle)cornerStyle lineWidth:(CGFloat)lineWidth;
- (void)setStrokedORBPath:(ORBPath)path transform:(CGAffineTransform)transform lineWidth:(CGFloat)lineWidth lineCap:(CGLineCap)lineCap lineJoin:(CGLineJoin)lineJoin miterLimit:(CGFloat)miterLimit dashPhase:(CGFloat)dashPhase dashPattern:(const CGFloat *_Nullable)dashPattern dashCount:(NSInteger)dashCount NS_SWIFT_NAME(setStrokedPath(_:transform:lineWidth:lineCap:lineJoin:miterLimit:dashPhase:dashPattern:dashCount:));
@end

ORB_ASSUME_NONNULL_END
#endif
