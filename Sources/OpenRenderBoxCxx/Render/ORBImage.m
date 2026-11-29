//
//  ORBImage.m
//  OpenRenderBox

#include <OpenRenderBox/ORBImage.h>

#if ORB_OBJC_FOUNDATION

CGAffineTransform ORBImageSimpleTransform(CGRect destination) {
    return CGAffineTransformIdentity;
}

CGAffineTransform ORBTiledImageTransform(CGSize pixelSize, CGFloat scale, CGPoint origin, CGRect source) {
    return CGAffineTransformIdentity;
}

ORBImage ORBImageMakeCGImage(CGImageRef image) {
    return (ORBImage){0};
}

ORBImage ORBImageMakeIOSurface(IOSurfaceRef surface) {
    return (ORBImage){0};
}

#endif /* ORB_OBJC_FOUNDATION */
