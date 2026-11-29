//
//  ORBShader.m
//  OpenRenderBox

#include <OpenRenderBox/ORBShader.h>

#if ORB_OBJC_FOUNDATION

@implementation ORBShaderLibrary

+ (ORBShaderLibrary *)defaultLibrary {
    static ORBShaderLibrary *library;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ library = [[self alloc] init]; });
    return library;
}

+ (ORBShaderLibrary *)defaultLibraryWithBundle:(NSBundle *)bundle { return [[self alloc] init]; }
+ (ORBShaderLibrary *)libraryWithData:(NSData *)data { return [[self alloc] init]; }
+ (ORBShaderLibrary *)libraryWithContentsOfURL:(NSURL *)url { return [[self alloc] init]; }

@end

@implementation ORBShader

- (instancetype)initWithLibrary:(ORBShaderLibrary *)library function:(NSString *)function {
    return [super init];
}

- (id)copyWithZone:(NSZone *)zone {
    ORBShader *copy = [[[self class] allocWithZone:zone] init];
    copy.type = self.type;
    return copy;
}

- (NSUInteger)numberOfArguments { return 0; }
- (ORBShaderArgument)argumentAtIndex:(NSUInteger)index { return (ORBShaderArgument){0}; }
- (void)setArgumentBytes:(const void *)bytes atIndex:(NSUInteger)index type:(uint32_t)type count:(NSUInteger)count flags:(uint32_t)flags {}
- (void)setArgumentData:(NSData *)data atIndex:(NSUInteger)index type:(uint32_t)type flags:(uint32_t)flags {}
- (void)setArgumentColorSpace:(ORBColorSpace)space atIndex:(NSUInteger)index {}

- (NSData *)encodedDataForDelegate:(id<ORBEncoderDelegate>)delegate error:(NSError **)error {
    if (error) {
        *error = [NSError errorWithDomain:NSCocoaErrorDomain code:NSFeatureUnsupportedError userInfo:nil];
    }
    return nil;
}

+ (id)decodedObjectWithData:(NSData *)data delegate:(id<ORBDecoderDelegate>)delegate error:(NSError **)error {
    if (error) {
        *error = [NSError errorWithDomain:NSCocoaErrorDomain code:NSFeatureUnsupportedError userInfo:nil];
    }
    return nil;
}

@end

@interface ORBEmptyArchiveDelegate : NSObject <ORBEncoderDelegate, ORBDecoderDelegate>
@end

@implementation ORBEmptyArchiveDelegate
@end

id<ORBEncoderDelegate, ORBDecoderDelegate> ORBArchiveDelegate(uint32_t flags) {
    return [[ORBEmptyArchiveDelegate alloc] init];
}

#endif /* ORB_OBJC_FOUNDATION */
