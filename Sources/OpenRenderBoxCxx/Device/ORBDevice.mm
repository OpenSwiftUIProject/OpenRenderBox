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

- (void)compileShader:(ORBShader *)shader completionQueue:(dispatch_queue_t)queue handler:(void (^)(NSError *))handler {
    if (handler) {
        dispatch_async(queue ?: dispatch_get_main_queue(), ^{
            handler([NSError errorWithDomain:NSCocoaErrorDomain code:NSFeatureUnsupportedError userInfo:nil]);
        });
    }
}

@end

#endif /* ORB_OBJC_FOUNDATION */
