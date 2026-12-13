//
//  ORBDecoderDelegate.h
//  OpenRenderBox
//
//  Audited for 6.5.4
//  Status: Complete

#pragma once

#include <OpenRenderBox/ORBBase.h>

#if ORB_OBJC_FOUNDATION

#include <Foundation/Foundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <OpenRenderBox/ORBImage.h>

ORB_ASSUME_NONNULL_BEGIN
ORB_IMPLICIT_BRIDGING_ENABLED

@protocol ORBDecoderDelegate <NSObject>

@required

@optional

- (nullable CGFontRef)decodedCGFontWithData:(NSData *)data error:(NSError *_Nullable *_Nullable)error CF_RETURNS_NOT_RETAINED ORB_SWIFT_NAME(decodedCGFont(data:));
- (nullable CFTypeRef)decodedImageContentsWithData:(NSData *)data type:(ORBImageType *)type error:(NSError *_Nullable *_Nullable)error CF_RETURNS_NOT_RETAINED ORB_SWIFT_NAME(decodedImageContents(data:type:));
- (void)decodedMetadata:(NSData *)metadata;
- (nullable id)decodedShaderLibraryWithData:(NSData *)data error:(NSError *_Nullable *_Nullable)error;

@end

ORB_EXTERN_C_BEGIN

ORB_EXPORT CGFontRef _Nullable ORBDecoderCreateCGFontWithData(NSData *data) CF_RETURNS_RETAINED;

ORB_EXTERN_C_END

ORB_IMPLICIT_BRIDGING_DISABLED
ORB_ASSUME_NONNULL_END

#endif /* ORB_OBJC_FOUNDATION */
