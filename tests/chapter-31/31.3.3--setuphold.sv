// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c31_tc.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_setuphold
:description: $setuphold combines a setup and a hold check
:tags: 31.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input d, input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $setuphold(posedge clk, d, 4, 2, n);
  endspecify
endmodule

module top;
  logic d = 0, clk = 0;

  cell_t u (d, clk);

  initial begin
    // stable from 4 before to 2 after the clock
    #10 d = 1;
    #4 clk = 1;
    #2 d = 0;
    #1 $display(":assert: (%0d == 0)", u.c_n);
    #3 clk = 0;
    // setup violation
    #10 d = 1;
    #3 clk = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    #6 clk = 0;
    // hold violation
    #10 clk = 1;
    #1 d = 0;
    #1 $display(":assert: (%0d == 2)", u.c_n);
  end
endmodule
