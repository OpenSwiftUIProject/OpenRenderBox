//
//  ORBMeshGradientFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBMeshGradientFlags) {
    ORBMeshGradientFlagsLinearColor = 1 << 0,
    ORBMeshGradientFlagsPerceptualColor = 0x3,
    ORBMeshGradientFlagsSmoothsColors = 1 << 4,
};
