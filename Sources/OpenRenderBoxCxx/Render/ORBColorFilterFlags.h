//
//  ORBColorFilterFlags.h
//  OpenRenderBox

#pragma once

#include <OpenRenderBox/ORBBase.h>

typedef ORB_OPTIONS(uint32_t, ORBColorFilterFlags) {
    ORBColorFilterFlagsLinearColor = 1 << 0,
    ORBColorFilterFlagsDeviceColor = 1 << 1,
    ORBColorFilterFlagsPremultiplied = 1 << 2,
};
