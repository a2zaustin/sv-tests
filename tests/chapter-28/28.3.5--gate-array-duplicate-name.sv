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
:name: gate_array_duplicate_name
:description: one identifier cannot name two gate instance arrays
:tags: 28.3.5
:should_fail_because: an instance array identifier shall be associated with only one range
*/
module top(input [7:0] a, input [7:0] b, output [7:0] o);
  nand g[0:3] (o[3:0], a[3:0], b[3:0]), g[4:7] (o[7:4], a[7:4], b[7:4]);
endmodule
