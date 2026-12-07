//
//  ORBInterpolationMode.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_ENUM(int32_t, ORBInterpolationMode) {
    ORBInterpolationModeNone = 0,
    ORBInterpolationModeLinear = 1,
    ORBInterpolationModeLinearMipmap = 2,
    ORBInterpolationModeCubic = 3,
    ORBInterpolationModeCubicMipmap = 4,
    ORBInterpolationModeLowQuality = 5,
    ORBInterpolationModeMediumQuality = 6,
    ORBInterpolationModeHighQuality = 7,
    ORBInterpolationModeLinearLevel = 8,
    ORBInterpolationModeCubicLevel = 9,
    ORBInterpolationModeQuadratic = 10,
    ORBInterpolationModeQuadraticLevel = 11,
    ORBInterpolationModeQuadraticMipmap = 12,
};
