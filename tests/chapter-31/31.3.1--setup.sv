// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c31_tc.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_setup
:description: $setup reports data that changes within the limit before the clock
:tags: 31.3.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input d, input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $setup(d, posedge clk, 3, n);
  endspecify
endmodule

module top;
  logic d = 0, clk = 0;

  cell_t u (d, clk);

  initial begin
    // exactly at the limit: no violation
    #10 d = 1;
    #3 clk = 1;
    #1 $display(":assert: (%0d == 0)", u.c_n);
    #6 clk = 0;
    #10 d = 0;
    #2 clk = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    // a change after the clock is not a setup violation
    d = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
  end
endmodule
