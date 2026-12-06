//
//  ORBLayerFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBLayerFlags) {
    ORBLayerFlagsNeedsBackground = 1 << 0,
    ORBLayerFlagsAlphaOnly = 1 << 1,
    ORBLayerFlagsLinearColor = 1 << 2,
    ORBLayerFlagsDeviceColor = 1 << 3,
    ORBLayerFlagsLowersTransition = 1 << 4,
    ORBLayerFlagsOnlyMetadata = 1 << 5,
};
