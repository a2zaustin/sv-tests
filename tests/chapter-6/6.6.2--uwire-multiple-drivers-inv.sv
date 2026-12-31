// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: uwire_multiple_drivers_inv
:description: a uwire net accepts only one driver
:should_fail_because: a uwire net is connected to more than one driver
:tags: 6.6.2
*/
module top (input logic a, input logic b);
  uwire w;
  assign w = a;
  assign w = b;
endmodule
