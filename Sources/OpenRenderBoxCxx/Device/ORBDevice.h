//
//  ORBDevice.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

#if ORB_OBJC_FOUNDATION

#include <Foundation/Foundation.h>
#include <Metal/Metal.h>
#include <OpenRenderBox/ORBImageRenderer.h>
#include <dispatch/dispatch.h>

@class ORBShader;
@protocol MTLCaptureScope, MTLDevice, OS_dispatch_queue;

ORB_ASSUME_NONNULL_BEGIN

@interface ORBDevice: NSObject <ORBImageRenderer>

@property (readonly, nonatomic) id<MTLDevice> device;
@property (readonly, nonatomic) NSObject<OS_dispatch_queue> *queue;
@property (readonly, nonatomic, nullable) id<MTLCaptureScope> captureScope;
@property NSUInteger GPUPriority;
@property NSUInteger backgroundGPUPriority;

/* class methods */
+ (nullable instancetype)sharedDefaultDevice ORB_SWIFT_NAME(sharedDefault());
+ (NSArray<ORBDevice *> *)allDevices;
+ (BOOL)isSupported;
+ (void)setAllowsRenderingInBackground:(BOOL)background;
+ (BOOL)allowsRenderingInBackground;
+ (NSUInteger)defaultBackgroundGPUPriority;
+ (NSUInteger)defaultGPUPriority;
+ (BOOL)isRunningInBackground;
+ (void)setDefaultBackgroundGPUPriority:(NSUInteger)gpupriority;
+ (void)setDefaultGPUPriority:(NSUInteger)gpupriority;
+ (nullable instancetype)sharedDevice:(id<MTLDevice>)device ORB_SWIFT_NAME(sharedDevice(_:));
#if TARGET_OS_OSX
+ (nullable instancetype)sharedDeviceForDisplay:(unsigned int)display ORB_SWIFT_NAME(sharedDevice(forDisplay:));
#endif

/* instance methods */
- (instancetype)initWithDevice:(id<MTLDevice>)device;
- (nullable CGImageRef)renderImageInRect:(CGRect)rect options:(nullable id)options renderer:(nullable id /* block */)renderer;
- (void)collectResources;
- (nullable id)pipelineDescriptions:(nullable id)descriptions extraColorFormats:(nullable id)formats;
- (void)renderImageInRect:(CGRect)rect options:(nullable id)options renderer:(nullable id /* block */)renderer completionQueue:(nullable id)queue handler:(nullable id /* block */)handler;

@end

@interface ORBDevice (ORBShader)

- (void)compileShader:(ORBShader *)shader
       completionQueue:(nullable dispatch_queue_t)queue
                handler:(void (^ _Nullable)(NSError *_Nullable error))handler;
- (BOOL)compileShader:(ORBShader *)shader error:(NSError * _Nullable * _Nullable)error;

@end

ORB_ASSUME_NONNULL_END

#endif /* ORB_OBJC_FOUNDATION */
