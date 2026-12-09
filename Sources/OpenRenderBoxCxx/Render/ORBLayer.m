//
//  ORBLayer.m
//  OpenRenderBox

#include <OpenRenderBox/ORBLayer.h>

#if ORB_OBJC_FOUNDATION

@implementation ORBLayer

- (BOOL)isDrawableAvailable {
    return NO;
}

- (BOOL)displayWithBounds:(CGRect)bounds callback:(void (ORB_NOESCAPE ^)(ORBDisplayList *list))callback {
    if (CGRectIsEmpty(bounds)) {
        return NO;
    }
    ORBDisplayList *list = [[ORBDisplayList alloc] init];
    callback(list);
    return YES;
}

- (void)drawInDisplayList:(ORBDisplayList *)list {}

- (void)waitUntilAsyncRenderingCompleted {}

@end

#endif /* ORB_OBJC_FOUNDATION */
