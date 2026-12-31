// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/366


/*
:name: past_gating_expression
:description: $past counts only the clock ticks at which its gating expression holds
:tags: 16.9.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire en = cyc[0];  // enabled at the odd ticks
  int passes = 0, f_1 = 0, f_2 = 0;
  assert property (@(posedge clk)
      cyc < 2 || $past(cyc, 1, en) == (cyc[0] ? cyc - 2 : cyc - 1)) passes++; else f_1++;
  assert property (@(posedge clk)
      cyc < 4 || $past(cyc, 2, en) == (cyc[0] ? cyc - 4 : cyc - 3)) else f_2++;

  initial begin
    #98;
    $display(":assert: (%0d == 10)", passes);
    $display(":assert: (%0d == 0)", f_1);
    $display(":assert: (%0d == 0)", f_2);
    $finish;
  end
endmodule
