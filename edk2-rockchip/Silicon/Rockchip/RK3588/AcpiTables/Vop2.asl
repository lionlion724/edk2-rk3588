/** @file
 *
 *  Orange Pi 5 Pro (RK3588S) VOP2 display-controller resources.
 *
 *  This board has two physical HDMI connectors:
 *    HDMI connector 1: native HDMI0 controller.
 *    HDMI connector 2: DP0 controller through the LT8711UXD DP-to-HDMI bridge.
 *
 *  SPDX-License-Identifier: BSD-2-Clause-Patent
 *
 **/
#include "AcpiTables.h"

Device (VOP2)
{
  Name (_HID, "RKCP5650")
  Name (_CID, 0)
  Name (_UID, 0)

  Method (_STA)
  {
    Return (0x0F)
  }

  Name (_CRS, ResourceTemplate ()
  {
    // VOP2 core and gamma LUT.
    Memory32Fixed (ReadWrite, 0xFDD90000, 0x4200)
    Memory32Fixed (ReadWrite, 0xFDD95000, 0x1000)

    // Physical HDMI connector 1: native HDMI0.
    Memory32Fixed (ReadWrite, 0xFDE80000, 0x20000)

    // Physical HDMI connector 2: DP0 -> LT8711UXD -> HDMI.
    Memory32Fixed (ReadWrite, 0xFDE50000, 0x4000)

    // VOP2: GIC_SPI 156 -> ACPI GSIV 188.
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 188 }

    // HDMI0: AVP=169, CEC=170, eARC=171, main=172, HPD=360.
    // GIC SPI values are converted to GSIV by adding 32.
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 201 }
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 202 }
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 203 }
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 204 }
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 392 }

    // DP0: GIC_SPI 161 -> ACPI GSIV 193.
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 193 }
  })
}
