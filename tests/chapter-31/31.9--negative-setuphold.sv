// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/negative_timing_checks.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_negative_setuphold
:description: negative limits, timestamp conditions and delayed signals of $setuphold and $recrem
:tags: 31.9
:unsynthesizable: 1
*/
module top(input clk, input d, input te, input rst, output reg q);
  wire dclk, dd, dte, drst;
  wire te_off = dte !== 1'b1;
  reg notifier;

  always @(posedge dclk or negedge drst)
    if (!drst) q <= 0;
    else q <= dd;

  specify
    $setuphold(posedge clk, d, -3, 8, notifier, , te_off, dclk, dd);
    $setuphold(posedge clk, te, 5, -2, notifier, te_off, , dclk, dte);
    $setuphold(posedge clk, d, 0:1:2, 1, , , , dclk);
    $recrem(posedge rst, posedge clk, -1, 4, notifier, , , drst, dclk);
  endspecify
endmodule
