// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/ch29_udps.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: udp_conflicting_rows
:description: the same inputs cannot select two different outputs
:tags: 29.3.4
:should_fail_because: two rows with the same inputs have different outputs
*/
primitive p (o, a, b);
  output o;
  input a, b;
  table
    0 0 : 0;
    0 1 : 0;
    1 0 : 0;
    0 1 : 1;
  endtable
endprimitive

module top(input a, input b, output o);
  p u (o, a, b);
endmodule
