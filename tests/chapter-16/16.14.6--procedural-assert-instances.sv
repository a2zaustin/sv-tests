// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2281


/*
:name: procedural_assert_instances
:description: a procedural concurrent assertion is checked in each instance, when it is reached
:tags: 16.14.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module check(input logic clk, en, a);
  int passes = 0, fails = 0;
  always @(posedge clk)
    if (en) assert property (a) passes++; else fails++;
endmodule

module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire en = cyc[0];
  check u0(clk, en, 1'b1);
  check u1(clk, en, 1'b0);
  check u2(clk, 1'b1, en);

  initial begin
    #78;
    $display(":assert: (%0d == 4)", u0.passes);
    $display(":assert: (%0d == 0)", u0.fails);
    $display(":assert: (%0d == 0)", u1.passes);
    $display(":assert: (%0d == 4)", u1.fails);
    $display(":assert: (%0d == 4)", u2.passes);
    $display(":assert: (%0d == 4)", u2.fails);
    $finish;
  end
endmodule
