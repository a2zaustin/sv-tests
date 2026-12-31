// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_vector_signal
:description: several bits of a vector that change together are one transition
:tags: 31.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input [3:0] d, input clk);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $setup(d, posedge clk, 3, n);
  endspecify
endmodule

module top;
  logic [3:0] d = 0;
  logic clk = 0;

  cell_t u (d, clk);

  initial begin
    #10 d = 4'b1111;
    #1 clk = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
    #5 clk = 0;
    #10 d = 4'b1011;
    #1 clk = 1;
    #1 $display(":assert: (%0d == 2)", u.c_n);
  end
endmodule
