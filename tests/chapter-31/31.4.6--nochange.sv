// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_nochange
:description: $nochange reports data that changes while the clock is high
:tags: 31.4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input clk, input d);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $nochange(posedge clk, d, 0, 0, n);
  endspecify
endmodule

module top;
  logic clk = 0, d = 0;

  cell_t u (clk, d);

  initial begin
    // changes outside the high level
    #5 d = 1;
    #5 clk = 1;
    #10 clk = 0;
    #5 d = 0;
    #5 $display(":assert: (%0d == 0)", u.c_n);
    clk = 1;
    #5 d = 1;
    #5 clk = 0;
    #5 $display(":assert: (%0d == 1)", u.c_n);
  end
endmodule
