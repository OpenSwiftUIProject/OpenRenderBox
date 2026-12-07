//
//  ORBBlurFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBBlurFlags) {
    ORBBlurFlagsOpaque = 1 << 0,
    ORBBlurFlagsLinearColor = 1 << 1,
    ORBBlurFlagsDeviceColor = 1 << 2,
    ORBBlurFlagsDither = 1 << 3,
    ORBBlurFlagsLowQuality = 1 << 4,
    ORBBlurFlagsMediumQuality = 2 << 4,
    ORBBlurFlagsHighQuality = 3 << 4,
};
