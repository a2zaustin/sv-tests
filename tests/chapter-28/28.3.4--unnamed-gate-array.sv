// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/728


/*
:name: unnamed_gate_array
:description: an array of gate instances must have a name
:tags: 28.3.4
:should_fail_because: an array of primitive instances shall be named
*/
module top(input [3:0] a, input [3:0] b, output [3:0] o);
  nand [3:0] (o, a, b);
endmodule
