// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/738


/*
:name: property_operator_precedence
:description: not binds weaker than intersect and stronger than and
:tags: 16.12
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

  int f_intersect = 0, f_and = 0;
  assert property (@(posedge clk) not a intersect b) else f_intersect++; // not (a intersect b)
  assert property (@(posedge clk) not a and b) else f_and++;             // (not a) and b

  initial begin
    #78;
    $display(":assert: (%0d == 2)", f_intersect);
    $display(":assert: (%0d == 6)", f_and);
    $finish;
  end
endmodule
