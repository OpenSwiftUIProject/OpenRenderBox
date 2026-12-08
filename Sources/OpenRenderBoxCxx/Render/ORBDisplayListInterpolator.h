//
//  ORBDisplayListInterpolator.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

#if ORB_OBJC_FOUNDATION

#include <OpenRenderBox/ORBDisplayListContents.h>
#include <OpenRenderBox/ORBDrawingState.h>
#include <Foundation/Foundation.h>
#include <CoreGraphics/CoreGraphics.h>

ORB_ASSUME_NONNULL_BEGIN

typedef NSString *ORBDisplayListInterpolatorOptionKey NS_TYPED_EXTENSIBLE_ENUM;

ORB_EXPORT ORBDisplayListInterpolatorOptionKey const ORBDisplayListInterpolatorTransition ORB_SWIFT_NAME(ORBDisplayListInterpolatorOptionKey.transition);
ORB_EXPORT ORBDisplayListInterpolatorOptionKey const ORBDisplayListInterpolatorAnimation ORB_SWIFT_NAME(ORBDisplayListInterpolatorOptionKey.animation);
ORB_EXPORT ORBDisplayListInterpolatorOptionKey const ORBDisplayListInterpolatorFadeInOutFraction ORB_SWIFT_NAME(ORBDisplayListInterpolatorOptionKey.fadeInOutFraction);

// TODO
@interface ORBDisplayListInterpolator : NSObject <NSCopying>

@property (retain, nonatomic) id<ORBDisplayListContents> from;
@property (readonly, nonatomic) id<ORBDisplayListContents> to;
@property (readonly, copy, nonatomic, nullable) NSDictionary<ORBDisplayListInterpolatorOptionKey, id> *options;
@property (readonly, nonatomic, getter=isIdentity) BOOL identity;
@property (readonly, nonatomic) BOOL onlyFades;
@property (readonly, nonatomic) double activeDuration;

+ (instancetype)interpolatorWithFrom:(id<ORBDisplayListContents>)from to:(id<ORBDisplayListContents>)to options:(nullable NSDictionary<ORBDisplayListInterpolatorOptionKey, id> *)options;
+ (instancetype)newInterpolatorWithFrom:(id<ORBDisplayListContents>)from to:(id<ORBDisplayListContents>)to options:(nullable NSDictionary<ORBDisplayListInterpolatorOptionKey, id> *)options;

- (instancetype)initWithFrom:(id<ORBDisplayListContents>)from to:(id<ORBDisplayListContents>)to options:(nullable NSDictionary<ORBDisplayListInterpolatorOptionKey, id> *)options;
- (id)copyWithZone:(nullable NSZone *)zone;
- (void)drawInState:(ORBDrawingState)state by:(float)by;
- (CGRect)boundingRectWithProgress:(float)progress;
- (id<ORBDisplayListContents>)contentsWithProgress:(float)progress;
- (id<ORBDisplayListContents>)copyContentsWithProgress:(float)progress;
- (double)maxAbsoluteVelocityWithProgress:(float)progress;

@end

ORB_ASSUME_NONNULL_END

#endif /* ORB_OBJC_FOUNDATION */
