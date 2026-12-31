// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_width
:description: $width reports pulses narrower than the limit but not glitches below the threshold
:tags: 31.4.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $width(posedge clk, 6, 2, n);
  endspecify
endmodule

module top;
  logic clk = 0;

  cell_t u (clk);

  initial begin
    #10 clk = 1;
    #1 clk = 0;
    #1 $display(":assert: (%0d == 0)", u.c_n);
    #9 clk = 1;
    #4 clk = 0;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    #9 clk = 1;
    #6 clk = 0;
    #1 $display(":assert: (%0d == 1)", u.c_n);
  end
endmodule
