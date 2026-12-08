//
//  ORBDisplayListInterpolator.m
//  OpenRenderBox

#include <OpenRenderBox/ORBDisplayListInterpolator.h>

#if ORB_OBJC_FOUNDATION

ORBDisplayListInterpolatorOptionKey const ORBDisplayListInterpolatorTransition = @"transition";
ORBDisplayListInterpolatorOptionKey const ORBDisplayListInterpolatorAnimation = @"animation";
ORBDisplayListInterpolatorOptionKey const ORBDisplayListInterpolatorFadeInOutFraction = @"fadeInOutFraction";

@implementation ORBDisplayListInterpolator

- (void)drawInState:(ORBDrawingState)state by:(float)by {}

@end

#endif /* ORB_OBJC_FOUNDATION */
