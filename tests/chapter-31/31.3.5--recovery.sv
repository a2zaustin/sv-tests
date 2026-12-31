// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_recovery
:description: $recovery reports a clock too soon after the reset is released
:tags: 31.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input rst, input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $recovery(posedge rst, posedge clk, 4, n);
  endspecify
endmodule

module top;
  logic rst = 0, clk = 0;

  cell_t u (rst, clk);

  task clear;
    #3 clk = 0; rst = 0;
    #20;
  endtask

  initial begin
    #20;
    // the clock 2 after the release of the reset
    rst = 1;
    #2 clk = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    clear;
    // the reset release 2 after the clock
    clk = 1;
    #2 rst = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    clear;
    // both exactly at the limit
    rst = 1;
    #4 clk = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    clear;
    clk = 1;
    #3 rst = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
  end
endmodule
