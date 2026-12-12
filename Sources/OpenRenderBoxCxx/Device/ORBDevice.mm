//
//  ORBDevice.mm
//  OpenRenderBox

#include <OpenRenderBox/ORBDevice.h>

#if ORB_OBJC_FOUNDATION

#include <Foundation/Foundation.h>

@implementation ORBDevice

+ (id)sharedDefaultDevice {
    // TODO
    return nil;
}

+ (id)allDevices {
    // TODO
    return nil;
}

+ (BOOL)isSupported {
    id device = [self sharedDefaultDevice];
    return device != nil;
}

- (instancetype)initWithDevice:(id<MTLDevice>)device {
    self = [super init];
    if (self) {
        // TODO
    }
    return self;
}

- (CGImageRef)renderImageInRect:(CGRect)rect
                       options:(NSDictionary<ORBImageRendererProperty, id> *)options
                      renderer:(void (ORB_NOESCAPE ^)(ORBDisplayList *))renderer {
    return [[ORBNullDevice sharedDevice] renderImageInRect:rect options:options renderer:renderer];
}

- (void)renderImageInRect:(CGRect)rect
                  options:(NSDictionary<ORBImageRendererProperty, id> *)options
                 renderer:(void (ORB_NOESCAPE ^)(ORBDisplayList *))renderer
          completionQueue:(dispatch_queue_t)queue
                  handler:(void (^)(CGImageRef _Nullable))handler {
    [[ORBNullDevice sharedDevice] renderImageInRect:rect
                                           options:options
                                          renderer:renderer
                                   completionQueue:queue
                                           handler:handler];
}

@end

@implementation ORBDevice (ORBShader)

- (void)compileShader:(ORBShader *)shader completionQueue:(dispatch_queue_t)queue handler:(void (^)(NSError *))handler {
    if (handler) {
        dispatch_async(queue ?: dispatch_get_main_queue(), ^{
            handler([NSError errorWithDomain:NSCocoaErrorDomain code:NSFeatureUnsupportedError userInfo:nil]);
        });
    }
}

- (BOOL)compileShader:(ORBShader *)shader error:(NSError **)error {
    if (error) {
        *error = [NSError errorWithDomain:NSCocoaErrorDomain code:NSFeatureUnsupportedError userInfo:nil];
    }
    return NO;
}

@end

#endif /* ORB_OBJC_FOUNDATION */
