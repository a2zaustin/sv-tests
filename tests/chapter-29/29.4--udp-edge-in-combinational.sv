// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_udp_bad_comb_trigger.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: udp_edge_in_combinational
:description: a combinational udp cannot have an edge in its table
:tags: 29.4
:should_fail_because: an edge indicator is only allowed in a sequential udp
*/
primitive p (o, a, b);
  output o;
  input a, b;
  table
    0    0 : 0;
    (01) 1 : 1;
  endtable
endprimitive

module top(input a, input b, output o);
  p u (o, a, b);
endmodule
