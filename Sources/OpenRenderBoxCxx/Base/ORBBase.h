//
//  ORBBase.h
//  OpenRenderBox

#pragma once

#if DEBUG
#define ORB_ASSERTION
#else
#undef ORB_ASSERTION
#endif

#if __has_attribute(cold)
#define __cold          __attribute__((__cold__))
#else
#define __cold
#endif

#if __has_attribute(noreturn)
#define __dead2         __attribute__((__noreturn__))
#else
#define __dead2
#endif

#if defined(__cplusplus)
#define ORB_NOEXCEPT noexcept
#else
#define ORB_NOEXCEPT
#endif

#if defined(__GNUC__)
#define ORB_INLINE __inline__ __attribute__((always_inline))
#elif defined(__cplusplus)
#define ORB_INLINE inline
#else
#define ORB_INLINE
#endif

#if defined(__cplusplus)
#define ORB_CONSTEXPR constexpr
#else
#define ORB_CONSTEXPR
#endif

#if __has_attribute(noescape)
#define ORB_NOESCAPE __attribute__((noescape))
#else
#define ORB_NOESCAPE
#endif

#include <CoreFoundation/CoreFoundation.h>
#include <stdint.h>
#include <stdbool.h>
#include <OpenRenderBox/ORBSwiftSupport.h>
#include <OpenRenderBox/ORBTargetConditionals.h>

// TODO: Define ORB_ENUM, ORB_OPTIONS, and related macros directly instead of
// forwarding to CF_* so behavior does not depend on platform CoreFoundation headers.
#define ORB_ENUM CF_ENUM
#define ORB_CLOSED_ENUM CF_CLOSED_ENUM
// On Darwin, ClangImporter only recognizes the C++ anonymous-enum OptionSet
// expansion when it originates from a macro literally named `CF_OPTIONS` or
// `NS_OPTIONS`, so Darwin must forward `ORB_OPTIONS` to `CF_OPTIONS`.
// On non-Darwin platforms, swift-corelibs-foundation expands `CF_OPTIONS` to
// `_type _name; enum ... : _type` in C++ mode, which imports `_name` as a raw
// integer typealias under `.interoperabilityMode(.Cxx)` and breaks cross-module
// deserialization with non-C++-interop Swift targets; use the named `flag_enum`
// form there so C and C++ modes import the same OptionSet type.
#if !ORB_TARGET_OS_DARWIN && (__cplusplus) && __CF_ENUM_FIXED_IS_AVAILABLE
#define ORB_OPTIONS(_type, _name) int __ORB_OPTIONS_ ## _name; enum __CF_OPTIONS_ATTRIBUTES _name : _type; typedef enum _name _name; enum _name : _type
#else
#define ORB_OPTIONS CF_OPTIONS
#endif
#define ORB_EXTERN_C_BEGIN CF_EXTERN_C_BEGIN
#define ORB_EXTERN_C_END CF_EXTERN_C_END
#define ORB_ASSUME_NONNULL_BEGIN CF_ASSUME_NONNULL_BEGIN
#define ORB_ASSUME_NONNULL_END CF_ASSUME_NONNULL_END
#define ORB_IMPLICIT_BRIDGING_ENABLED CF_IMPLICIT_BRIDGING_ENABLED
#define ORB_IMPLICIT_BRIDGING_DISABLED CF_IMPLICIT_BRIDGING_DISABLED
#define ORB_EXPORT CF_EXPORT
#define ORB_BRIDGED_TYPE CF_BRIDGED_TYPE

#if ORB_TARGET_OS_DARWIN && __OBJC__
#define ORB_OBJC_FOUNDATION 1
#else
#define ORB_OBJC_FOUNDATION 0
#endif /* TARGET_OS_DARWIN && __OBJC__ */
