// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/220
// Based on https://github.com/aionhw/xezim/issues/484


/*
:name: implies_iff
:description: property operators implies and iff
:tags: 16.12.8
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

  int f_implies = 0, f_iff = 0;
  assert property (@(posedge clk) a implies b) else f_implies++;
  assert property (@(posedge clk) a iff b) else f_iff++;

  initial begin
    #78;
    $display(":assert: (%0d == 2)", f_implies);
    $display(":assert: (%0d == 4)", f_iff);
    $finish;
  end
endmodule
