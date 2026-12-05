//
//  ORBDisplayList.m
//  OpenRenderBox

#include <OpenRenderBox/ORBDisplayList.h>
#include <Render/Private/_ORBDisplayListContents.h>

#if ORB_OBJC_FOUNDATION

ORBDisplayListRenderKey const ORBDisplayListRenderRasterizationScale = @"rasterizationscale";

@interface ORBDisplayList () <_ORBDisplayListContents>
@end

@implementation ORBDisplayList

- (BOOL)isEmpty {
    return YES;
}

- (BOOL)empty {
    return [self isEmpty];
}

- (void)renderInContext:(CGContextRef)context options:(id)options {}

- (id<ORBDisplayListContents>)moveContents {
    return [[ORBDisplayList alloc] init];
}

- (CGContextRef)beginCGContextWithAlpha:(float)alpha {
    return [self beginCGContextWithAlpha:alpha flags:0];
}

- (CGContextRef)beginCGContextWithAlpha:(float)alpha flags:(unsigned int)flags {
    return ORBDrawingStateBeginCGContext(ORBDisplayListGetState(self), alpha, flags);
}

- (void)endCGContext {
    ORBDrawingStateEndCGContext(ORBDisplayListGetState(self));
}

@end

ORBDrawingState ORBDisplayListGetState(ORBDisplayList *list) {
    // An empty state uses its display list as its opaque handle.
    return (ORBDrawingState)(__bridge void *)list;
}

#endif /* ORB_OBJC_FOUNDATION */
