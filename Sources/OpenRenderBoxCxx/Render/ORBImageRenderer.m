//
//  ORBImageRenderer.m
//  OpenRenderBox

#include <OpenRenderBox/ORBImageRenderer.h>

#if ORB_OBJC_FOUNDATION

#include <OpenRenderBox/ORBColorMode.h>
#include <OpenRenderBox/ORBDisplayList.h>
#include <math.h>

ORBImageRendererProperty const ORBImageRendererScale = @"scale";
ORBImageRendererProperty const ORBImageRendererColorMode = @"colorMode";
ORBImageRendererProperty const ORBImageRendererOpaque = @"opaque";
ORBImageRendererProperty const ORBImageRendererBackgroundGPUMode = @"backgroundGPUMode";

@implementation ORBNullDevice

+ (instancetype)sharedDevice {
    static ORBNullDevice *device;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        device = [[ORBNullDevice alloc] init];
    });
    return device;
}

- (CGImageRef)renderImageInRect:(CGRect)rect
                       options:(NSDictionary<ORBImageRendererProperty, id> *)options
                      renderer:(void (ORB_NOESCAPE ^)(ORBDisplayList *))renderer {
    NSNumber *scaleOption = options[ORBImageRendererScale];
    CGFloat scale = scaleOption ? scaleOption.doubleValue : 1;
    CGFloat width = ceil(rect.size.width * scale);
    CGFloat height = ceil(rect.size.height * scale);
    if (scale <= 0 || width <= 0 || height <= 0 || !isfinite(width) || !isfinite(height)) {
        return NULL;
    }

    ORBDisplayList *list = [[ORBDisplayList alloc] init];
    list.profile = 1;
    list.deviceScale = 1;
    list.contentRect = CGRectMake(0, 0, width, height);
    list.defaultColorSpace = ORBColorModeWorkingColorSpace([options[ORBImageRendererColorMode] intValue]);
    list.linearColors = list.defaultColorSpace == ORBColorSpaceLinearSRGB;
    list.CTM = CGAffineTransformMake(scale, 0, 0, scale, -rect.origin.x * scale, -rect.origin.y * scale);
    renderer(list);

    // Display list replay into a bitmap is not implemented yet.
    return NULL;
}

- (void)renderImageInRect:(CGRect)rect
                  options:(NSDictionary<ORBImageRendererProperty, id> *)options
                 renderer:(void (ORB_NOESCAPE ^)(ORBDisplayList *))renderer
          completionQueue:(dispatch_queue_t)queue
                  handler:(void (^)(CGImageRef _Nullable))handler {
    CGImageRef image = [self renderImageInRect:rect options:options renderer:renderer];
    dispatch_async(queue, ^{
        handler(image);
        if (image) {
            CGImageRelease(image);
        }
    });
}

@end

#endif /* ORB_OBJC_FOUNDATION */
