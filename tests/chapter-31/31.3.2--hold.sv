// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_hold
:description: $hold reports data that changes with the clock or within the limit after it
:tags: 31.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input d, input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $hold(posedge clk, d, 3, n);
  endspecify
endmodule

module top;
  logic d = 0, clk = 0;

  cell_t u (d, clk);

  initial begin
    // exactly at the limit: no violation
    #10 clk = 1;
    #3 d = 1;
    #1 $display(":assert: (%0d == 0)", u.c_n);
    #6 clk = 0;
    #10 clk = 1;
    #2 d = 0;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    #7 clk = 0;
    // simultaneous: a violation
    #10 clk = 1; d = 1;
    #1 $display(":assert: (%0d == 2)", u.c_n);
  end
endmodule
