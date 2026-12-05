//
//  ORBDisplayListPredicate.m
//  OpenRenderBox

#include <OpenRenderBox/ORBDisplayListPredicate.h>

#if ORB_OBJC_FOUNDATION

@implementation ORBDisplayListPredicate

- (void)removeAll {}

- (void)addConditionWithFillColor:(ORBColor)color colorSpace:(ORBColorSpace)colorSpace {}

- (id<ORBDisplayListContents>)copyFilteredDisplayList:(id<ORBDisplayListContents>)list {
    return list;
}

@end

#endif /* ORB_OBJC_FOUNDATION */
