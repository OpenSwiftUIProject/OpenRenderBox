//
//  ORBShape.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#import <Foundation/Foundation.h>

ORB_ASSUME_NONNULL_BEGIN

@interface ORBShape : NSObject
@property (nonatomic) BOOL EOFill NS_SWIFT_NAME(eoFill);
@property (nonatomic, getter=isAntialiased) BOOL antialiased;
- (void)setRect:(CGRect)rect;
- (void)setEllipseInRect:(CGRect)rect NS_SWIFT_NAME(setEllipse(in:));
- (void)setPath:(CGPathRef)path;
@end

ORB_ASSUME_NONNULL_END
#endif
