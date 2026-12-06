//
//  ORBGradientFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBGradientFlags) {
    ORBGradientFlagsRepeat = 1 << 0,
    ORBGradientFlagsMirror = 1 << 1,
    ORBGradientFlagsUnclamped = ORBGradientFlagsRepeat | ORBGradientFlagsMirror,
    ORBGradientFlagsLegacyUnclamped = 1 << 2,
    ORBGradientFlagsEdgeModeMask = ORBGradientFlagsRepeat | ORBGradientFlagsMirror | ORBGradientFlagsLegacyUnclamped,
    ORBGradientFlagsLinearColor = 1 << 6,
    ORBGradientFlagsDeviceColor = 1 << 7,
    ORBGradientFlagsPerceptualColor = ORBGradientFlagsLinearColor | ORBGradientFlagsDeviceColor,
    ORBGradientFlagsMidpoints = 1 << 8,
    ORBGradientFlagsInterpolations = 1 << 9,
    ORBGradientFlagsSmooth = 1 << 10,
    ORBGradientFlagsInterpolationMask = 0xf << 8,
};
