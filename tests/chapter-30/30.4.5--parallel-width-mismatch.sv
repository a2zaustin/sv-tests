// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_spec.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_parallel_width_mismatch
:description: a parallel connection needs terminals of the same width
:tags: 30.4.5
:should_fail_because: the source and destination of a parallel connection have different widths
*/
module top(input [3:0] a, output [1:0] y);
  assign y = a[1:0] ^ a[3:2];
  specify
    (a => y) = 3;
  endspecify
endmodule
