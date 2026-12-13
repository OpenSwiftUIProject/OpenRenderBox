//
//  ORBImage.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>
#if ORB_OBJC_FOUNDATION
#import <CoreGraphics/CoreGraphics.h>
#import <IOSurface/IOSurfaceRef.h>

ORB_ASSUME_NONNULL_BEGIN
ORB_IMPLICIT_BRIDGING_ENABLED
ORB_EXTERN_C_BEGIN

typedef ORB_ENUM(int32_t, ORBImageType) {
    ORBImageTypeCGImage = 0,
    ORBImageTypeIOSurface = 1,
    ORBImageTypeRBSurface = 2,
    ORBImageTypeMTLTexture = 4,
};

typedef struct {
    ORBImageType type;
    void *_Nullable data;
} ORBImage;

typedef struct {
    CGFloat top, left, bottom, right;
} ORBImageCapInsets;

ORB_EXPORT CGAffineTransform ORBImageSimpleTransform(CGRect destination) ORB_SWIFT_NAME(ORBImage.transform(for:));
ORB_EXPORT CGAffineTransform ORBTiledImageTransform(CGSize pixelSize, CGFloat scale, CGPoint origin, CGRect source) ORB_SWIFT_NAME(ORBImage.tiledTransform(pixelSize:scale:origin:source:));

ORB_EXPORT ORBImage ORBImageMakeCGImage(CGImageRef image) ORB_SWIFT_NAME(ORBImage.init(_:));
ORB_EXPORT ORBImage ORBImageMakeIOSurface(IOSurfaceRef surface) ORB_SWIFT_NAME(ORBImage.init(surface:));

ORB_EXPORT CGImageRef _Nullable ORBImageCopyCGImage(ORBImage image) CF_RETURNS_RETAINED ORB_SWIFT_NAME(ORBImage.copyCGImage(self:));

ORB_EXTERN_C_END
ORB_IMPLICIT_BRIDGING_DISABLED
ORB_ASSUME_NONNULL_END
#endif
