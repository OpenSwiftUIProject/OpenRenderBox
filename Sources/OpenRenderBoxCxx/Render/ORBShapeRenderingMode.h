//
//  ORBShapeRenderingMode.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_ENUM(uint32_t, ORBShapeRenderingMode) {
    ORBShapeRenderingModeAntialiased = 0,
    ORBShapeRenderingModeNoAntialiasing = 1,
    ORBShapeRenderingModeInnerDistance = 2,
    ORBShapeRenderingModeOuterDistance = 3,
};
