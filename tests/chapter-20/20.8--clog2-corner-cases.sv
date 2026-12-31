// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c20_util.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: clog2_corner_cases
:description: $clog2 of 0, 1, wide values and negative values
:tags: 20.8
:type: simulation elaboration parsing
*/
module top;
  initial begin
    $display(":assert: (%0d == 0)", $clog2(0));
    $display(":assert: (%0d == 0)", $clog2(1));
    $display(":assert: (%0d == 3)", $clog2(5));
    $display(":assert: (%0d == 32)", $clog2(64'h1_0000_0000));
    $display(":assert: (%0d == 33)", $clog2(64'h1_0000_0001));
    // The argument is treated as an unsigned value.
    $display(":assert: (%0d == 32)", $clog2(-1));
  end
endmodule
