// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c31_more.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_width_without_edge
:description: the reference event of $width must be an edge
:tags: 31.4.4
:should_fail_because: the reference event of $width shall be an edge specification
*/
module top(input clk);
  specify
    $width(clk, 6);
  endspecify
endmodule
