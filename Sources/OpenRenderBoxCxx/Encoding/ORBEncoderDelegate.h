//
//  ORBEncoderDelegate.h
//  OpenRenderBox
//
//  Audited for 6.5.4
//  Status: Complete

#pragma once

#include <OpenRenderBox/ORBBase.h>

#if ORB_OBJC_FOUNDATION

#include <OpenRenderBox/ORBEncoderSet.h>
#include <OpenRenderBox/ORBImage.h>
#include <Foundation/Foundation.h>
#include <CoreGraphics/CoreGraphics.h>

@class ORBShaderLibrary;

ORB_ASSUME_NONNULL_BEGIN
ORB_IMPLICIT_BRIDGING_ENABLED

@protocol ORBEncoderDelegate <NSObject>

@required

@optional

@property (readonly, nonatomic, nullable) ORBEncoderSet *encoderSet;

- (nullable NSData *)encodedShaderLibraryData:(ORBShaderLibrary *)library error:(NSError *_Nullable *_Nullable)error;
- (nullable NSData *)encodedMetadata;
- (nullable NSData *)encodedCGFontData:(CGFontRef)cgFont error:(NSError *_Nullable *_Nullable)error ORB_SWIFT_NAME(encodedData(cgFont:));
- (nullable NSData *)encodedFontData:(NSData *)data cgFont:(CGFontRef)cgFont error:(NSError *_Nullable *_Nullable)error ORB_SWIFT_NAME(encodedFontData(data:cgFont:));
- (nullable NSData *)encodedFontSubsetData:(NSData *)data cgFont:(CGFontRef)cgFont error:(NSError *_Nullable *_Nullable)error;
- (nullable NSData *)encodedImageData:(ORBImage)image error:(NSError *_Nullable *_Nullable)error ORB_SWIFT_NAME(encodedData(image:));
- (BOOL)shouldEncodeFontSubset:(CGFontRef)cgFont ORB_SWIFT_NAME(shouldEncodeFontSubset(cgFont:));

@end

ORB_IMPLICIT_BRIDGING_DISABLED
ORB_ASSUME_NONNULL_END

#endif /* ORB_OBJC_FOUNDATION */
