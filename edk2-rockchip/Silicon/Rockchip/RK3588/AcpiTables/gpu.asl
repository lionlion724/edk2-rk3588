/** @file
 *
 *  Copyright (c) 2023, Justin Miller <justin.miller@reactos.org>
 *
 *  SPDX-License-Identifier: BSD-2-Clause-Patent
 *
 **/
#include "AcpiTables.h"

//
// Description: Mali G610 GPU (legacy render-only topology, ARMH5655)
//
Device (GPU0)
{
  Name (_HID, "ARMH5655")
  Name (_UID, 0)
  Method (_STA)
  {
    Return (0xF)
  }
  Name (_CRS, ResourceTemplate () {
    Memory32Fixed (ReadWrite, 0xfb000000, 0x200000)
    // job=92, mmu=93, gpu=94 => GSIV 124, 125, 126
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 124 }
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 125 }
    Interrupt (ResourceConsumer, Level, ActiveHigh, Shared) { 126 }
  })
}//GPU0
