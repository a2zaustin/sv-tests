// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_edge_control
:description: edge[01] matches fewer transitions than posedge
:tags: 31.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input d, input clk);
  reg n1 = 0;
  int c_n1 = 0;
  reg n2 = 0;
  int c_n2 = 0;
  reg n3 = 0;
  int c_n3 = 0;
  always @(n1) if ($time > 0) c_n1++;
  always @(n2) if ($time > 0) c_n2++;
  always @(n3) if ($time > 0) c_n3++;
  specify
    $setup(d, posedge clk, 4, n1);
    $setup(d, edge[01] clk, 4, n2);
    $setup(d, edge[x1, 10] clk, 4, n3);
  endspecify
endmodule

module top;
  logic d = 0, clk = 0;

  cell_t u (d, clk);

  initial begin
    // 0->x is a posedge only
    #10 d = 1;
    #1 clk = 1'bx;
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [1, 0, 0])", u.c_n1, u.c_n2, u.c_n3);
    #10 d = 0;
    #1 clk = 1;
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [2, 0, 1])", u.c_n1, u.c_n2, u.c_n3);
    #10 d = 1;
    #1 clk = 0;
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [2, 0, 2])", u.c_n1, u.c_n2, u.c_n3);
    #10 d = 0;
    #1 clk = 1;
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [3, 1, 2])", u.c_n1, u.c_n2, u.c_n3);
  end
endmodule
