// ORBShader.h
// OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBColor.h>

#if ORB_OBJC_FOUNDATION
#import <Foundation/Foundation.h>
#import <OpenRenderBox/ORBDecodable.h>
#import <OpenRenderBox/ORBDecoderDelegate.h>
#import <OpenRenderBox/ORBEncodable.h>
#import <OpenRenderBox/ORBEncoderDelegate.h>

ORB_ASSUME_NONNULL_BEGIN

@interface ORBShaderLibrary : NSObject
@property (class, nonatomic, readonly) ORBShaderLibrary *defaultLibrary NS_SWIFT_NAME(standard);
+ (ORBShaderLibrary *)defaultLibraryWithBundle:(NSBundle *)bundle NS_SWIFT_NAME(inBundle(_:));
+ (ORBShaderLibrary *)libraryWithData:(NSData *)data NS_SWIFT_NAME(from(data:));
+ (ORBShaderLibrary *)libraryWithContentsOfURL:(NSURL *)url NS_SWIFT_NAME(from(url:));
@end

typedef struct {
    uint32_t type;
    uint32_t flags;
    NSUInteger count;
    void *_Nullable bytes;
    int32_t colorSpace;
} ORBShaderArgument;

@interface ORBShader : NSObject <NSCopying, ORBEncodable, ORBDecodable>
@property (nonatomic) int32_t type;
@property (nonatomic, readonly) NSUInteger numberOfArguments;

- (instancetype)initWithLibrary:(ORBShaderLibrary *)library function:(NSString *)function;
- (ORBShaderArgument)argumentAtIndex:(NSUInteger)index;
- (void)setArgumentBytes:(const void *_Nullable)bytes atIndex:(NSUInteger)index type:(uint32_t)type count:(NSUInteger)count flags:(uint32_t)flags NS_SWIFT_NAME(setBytes(_:at:type:count:flags:));
- (void)setArgumentData:(NSData *)data atIndex:(NSUInteger)index type:(uint32_t)type flags:(uint32_t)flags NS_SWIFT_NAME(setData(_:at:type:flags:));
- (void)setArgumentColorSpace:(ORBColorSpace)space atIndex:(NSUInteger)index NS_SWIFT_NAME(setColorSpace(_:at:));
@end

ORB_EXTERN_C_BEGIN
ORB_EXPORT id<ORBEncoderDelegate, ORBDecoderDelegate> ORBArchiveDelegate(uint32_t flags);
ORB_EXTERN_C_END

ORB_ASSUME_NONNULL_END
#endif
