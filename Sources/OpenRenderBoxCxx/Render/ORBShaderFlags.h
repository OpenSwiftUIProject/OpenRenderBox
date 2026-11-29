//
//  ORBShaderFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBShaderFillFlags) {
    ORBShaderFillFlagsDithersColor = 1 << 0,
};

typedef ORB_OPTIONS(uint32_t, ORBShaderFilterFlags) {
    ORBShaderFilterFlagsColor = 1 << 0,
    ORBShaderFilterFlagsDistortion = 1 << 1,
    ORBShaderFilterFlagsDithersColor = 1 << 4,
    ORBShaderFilterFlagsAlphaOnlyLayer = 1 << 6,
};
