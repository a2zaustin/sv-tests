// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c31_more.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_conditioned_events
:description: a timing check event counts only while its condition is true
:tags: 31.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input d, input clk, input en);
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
    $setup(d, posedge clk &&& en, 3, n1);
    $setup(d, posedge clk &&& ~en, 3, n2);
    $setup(d, posedge clk &&& (en === 1'b1), 3, n3);
  endspecify
endmodule

module top;
  logic d = 0, clk = 0, en = 0;

  cell_t u (d, clk, en);

  initial begin
    #10 d = 1;
    #1 clk = 1;
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [0, 1, 0])", u.c_n1, u.c_n2, u.c_n3);
    #5 clk = 0;
    #5 en = 1;
    #5 d = 0;
    #1 clk = 1;
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [1, 1, 1])", u.c_n1, u.c_n2, u.c_n3);
  end
endmodule
