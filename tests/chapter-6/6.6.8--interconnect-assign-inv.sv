// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638
// Based on https://github.com/aionhw/xezim/issues/125


/*
:name: interconnect_assign_inv
:description: an interconnect net cannot be used in a continuous assignment
:should_fail_because: an interconnect net is the target of a continuous assignment
:tags: 6.6.8
*/
module top;
  interconnect w;
  assign w = 1'b1;
endmodule
