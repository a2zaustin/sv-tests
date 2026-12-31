// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c29_udp.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: udp_two_edges_in_row
:description: a table entry can have a transition on one input only
:tags: 29.6
:should_fail_because: each table entry can have a transition on at most one input
*/
primitive p (q, a, b);
  output reg q;
  input a, b;
  table
    (01) (01) : ? : 1;
    0    0    : ? : 0;
  endtable
endprimitive

module top(input a, input b, output q);
  p u (q, a, b);
endmodule
