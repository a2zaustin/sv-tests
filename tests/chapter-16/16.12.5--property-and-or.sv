// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/182


/*
:name: property_and_or
:description: conjunction and disjunction of properties
:tags: 16.12.4 16.12.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc[1];
  wire b = cyc[0];
  wire c = cyc[2];

  int f_or = 0, f_and = 0, f_impl = 0;
  assert property (@(posedge clk) a |-> b or c) else f_or++;                // tick 2
  assert property (@(posedge clk) (a |-> b) and (c |-> a)) else f_and++;    // ticks 2, 4, 5, 6
  assert property (@(posedge clk) (a |-> b) or (c |-> b)) else f_impl++;    // tick 6

  initial begin
    #78;
    $display(":assert: (%0d == 1)", f_or);
    $display(":assert: (%0d == 4)", f_and);
    $display(":assert: (%0d == 1)", f_impl);
    $finish;
  end
endmodule
