//
//  ORBImageRenderer.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

#if ORB_OBJC_FOUNDATION

#include <Foundation/Foundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <dispatch/dispatch.h>

@class ORBDisplayList;

ORB_ASSUME_NONNULL_BEGIN

typedef NSString *ORBImageRendererProperty NS_TYPED_EXTENSIBLE_ENUM;

ORB_EXPORT ORBImageRendererProperty const ORBImageRendererScale ORB_SWIFT_NAME(ORBImageRendererProperty.scale);
ORB_EXPORT ORBImageRendererProperty const ORBImageRendererColorMode ORB_SWIFT_NAME(ORBImageRendererProperty.colorMode);
ORB_EXPORT ORBImageRendererProperty const ORBImageRendererOpaque ORB_SWIFT_NAME(ORBImageRendererProperty.opaque);
ORB_EXPORT ORBImageRendererProperty const ORBImageRendererBackgroundGPUMode ORB_SWIFT_NAME(ORBImageRendererProperty.backgroundGPUMode);

@protocol ORBImageRenderer <NSObject>

@required

- (nullable CGImageRef)renderImageInRect:(CGRect)rect
                                options:(nullable NSDictionary<ORBImageRendererProperty, id> *)options
                               renderer:(void (ORB_NOESCAPE ^)(ORBDisplayList *list))renderer CF_RETURNS_RETAINED;
- (void)renderImageInRect:(CGRect)rect
                  options:(nullable NSDictionary<ORBImageRendererProperty, id> *)options
                 renderer:(void (ORB_NOESCAPE ^)(ORBDisplayList *list))renderer
          completionQueue:(dispatch_queue_t)queue
                  handler:(void (^)(CGImageRef _Nullable image))handler;

@end

@interface ORBNullDevice : NSObject <ORBImageRenderer>

+ (instancetype)sharedDevice ORB_SWIFT_NAME(shared());

@end

ORB_ASSUME_NONNULL_END

#endif /* ORB_OBJC_FOUNDATION */
