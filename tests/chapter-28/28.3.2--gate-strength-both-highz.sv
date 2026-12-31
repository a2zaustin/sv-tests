// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_strength_highz.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: gate_strength_both_highz
:description: the strength pair (highz0, highz1) is invalid on a gate
:tags: 28.3.2
:should_fail_because: the strength specification (highz0, highz1) is invalid
*/
module top(input a, input b, output o);
  and (highz0, highz1) g (o, a, b);
endmodule
