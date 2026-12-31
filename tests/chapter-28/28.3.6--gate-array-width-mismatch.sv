// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_gate_width_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: gate_array_width_mismatch
:description: too few terminal bits for a gate instance array
:tags: 28.3.6
:should_fail_because: two bits cannot be connected to four gate instances
*/
module top(input [1:0] in, output [3:0] out);
  buf g[3:0] (out, in);
endmodule
