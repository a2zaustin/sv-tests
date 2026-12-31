// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/220


/*
:name: eventually_range
:description: eventually and s_eventually with a range
:tags: 16.12.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {1, 4};
  wire b = cyc == 4;

  int f_strong = 0, f_weak = 0;
  // from 1 ticks 2 to 4, from 4 ticks 5 to 7
  assert property (@(posedge clk) a |-> s_eventually [1:3] b) else f_strong++;
  // from 1 ticks 2 and 3, from 4 ticks 5 and 6
  assert property (@(posedge clk) a |-> eventually [1:2] b) else f_weak++;

  initial begin
    #78;
    $display(":assert: (%0d == 1)", f_strong);
    $display(":assert: (%0d == 2)", f_weak);
    $finish;
  end
endmodule
