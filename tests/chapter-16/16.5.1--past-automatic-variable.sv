// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3082


/*
:name: past_automatic_variable
:description: a sampled value function takes the current value of an automatic variable
:tags: 16.5.1 16.9.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  int passes = 0, fails = 0;
  always @(posedge clk) begin
    automatic int v = cyc;
    assert property (@(posedge clk) $past(v) == v) passes++; else fails++;
  end

  initial begin
    #78;
    $display(":assert: (%0d == 8)", passes);
    $display(":assert: (%0d == 0)", fails);
    $finish;
  end
endmodule
