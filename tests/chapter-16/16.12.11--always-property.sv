// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/670
// Based on https://github.com/aionhw/xezim-core/issues/220


/*
:name: always_property
:description: always and s_always property operators
:tags: 16.12.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {1, 3};
  wire b = cyc != 5;

  int f_all = 0, f_range = 0, f_strong = 0;
  // the attempts from ticks 0 to 5 all fail at tick 5
  assert property (@(posedge clk) always b) else f_all++;
  // from 1 it checks ticks 2 to 4, from 3 ticks 4 to 6
  assert property (@(posedge clk) a |-> always [1:3] b) else f_range++;
  assert property (@(posedge clk) a |-> s_always [1:3] b) else f_strong++;

  initial begin
    #78;
    $display(":assert: (%0d == 6)", f_all);
    $display(":assert: (%0d == 1)", f_range);
    $display(":assert: (%0d == 1)", f_strong);
    $finish;
  end
endmodule
