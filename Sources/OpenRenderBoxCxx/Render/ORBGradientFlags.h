//
//  ORBGradientFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBGradientFlags) {
    ORBGradientFlagsRepeat = 1 << 0,
    ORBGradientFlagsMirror = 1 << 1,
    ORBGradientFlagsLinearColor = 1 << 6,
    ORBGradientFlagsDeviceColor = 1 << 7,
    ORBGradientFlagsPerceptualColor = 0xc0,
    ORBGradientFlagsInterpolations = 1 << 9,
};
