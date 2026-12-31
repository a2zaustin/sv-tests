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
:name: nexttime
:description: nexttime and s_nexttime with and without a constant
:tags: 16.12.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {1, 3};
  wire b = cyc == 3;

  int f_next = 0, f_zero = 0, f_two = 0, f_strong = 0;
  assert property (@(posedge clk) a |-> nexttime b) else f_next++;           // ticks 2 and 4
  assert property (@(posedge clk) a |-> nexttime [0] b) else f_zero++;       // ticks 1 and 3
  assert property (@(posedge clk) a |-> nexttime [2] b) else f_two++;        // ticks 3 and 5
  assert property (@(posedge clk) a |-> s_nexttime [2] b) else f_strong++;

  initial begin
    #78;
    $display(":assert: (%0d == 2)", f_next);
    $display(":assert: (%0d == 1)", f_zero);
    $display(":assert: (%0d == 1)", f_two);
    $display(":assert: (%0d == 1)", f_strong);
    $finish;
  end
endmodule
