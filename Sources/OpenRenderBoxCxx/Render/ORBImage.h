//
//  ORBImage.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>
#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#import <IOSurface/IOSurfaceRef.h>

ORB_ASSUME_NONNULL_BEGIN
ORB_EXTERN_C_BEGIN

typedef struct {
    int32_t type;
    void *_Nullable data;
} ORBImage;

typedef struct {
    CGFloat top, left, bottom, right;
} ORBImageCapInsets;

ORB_EXPORT CGAffineTransform ORBImageSimpleTransform(CGRect destination) ORB_SWIFT_NAME(ORBImage.transform(for:));
ORB_EXPORT CGAffineTransform ORBTiledImageTransform(CGSize pixelSize, CGFloat scale, CGPoint origin, CGRect source) ORB_SWIFT_NAME(ORBImage.tiledTransform(pixelSize:scale:origin:source:));

ORB_EXPORT ORBImage ORBImageMakeCGImage(CGImageRef image) ORB_SWIFT_NAME(ORBImage.init(_:));
ORB_EXPORT ORBImage ORBImageMakeIOSurface(IOSurfaceRef surface) ORB_SWIFT_NAME(ORBImage.init(surface:));

ORB_EXTERN_C_END
ORB_ASSUME_NONNULL_END
#endif
