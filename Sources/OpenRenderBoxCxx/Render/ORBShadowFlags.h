//
//  ORBShadowFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBShadowFlags) {
    ORBShadowFlagsAbove = 1 << 0,
    ORBShadowFlagsOnly = 1 << 1,
    ORBShadowFlagsInvertsAlpha = 1 << 2,
    ORBShadowFlagsDisablesGroup = 1 << 3,
    ORBShadowFlagsNoDither = 1 << 4,
};
