// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_period
:description: $period reports two equal edges closer than the limit
:tags: 31.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $period(posedge clk, 10, n);
  endspecify
endmodule

module top;
  logic clk = 0;

  cell_t u (clk);

  initial begin
    #10 clk = 1;
    #5 clk = 0;
    #5 clk = 1;
    #1 $display(":assert: (%0d == 0)", u.c_n);
    #3 clk = 0;
    #5 clk = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
  end
endmodule
