// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1509
// Based on https://github.com/aionhw/xezim/issues/1508


/*
:name: procedural_assert_other_event
:description: a procedural concurrent assertion queued between clock ticks starts at the next tick
:tags: 16.14.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit go = 0;
  initial begin
    #6 go = 1;   // clk has been high since 5
    #10 go = 0;
    #10 go = 1;
  end

  int passes = 0, sum = 0;
  always @(posedge go)
    assert property (@(posedge clk) 1'b1) begin passes++; sum += $time; end

  initial begin
    #58;
    $display(":assert: (%0d == 2)", passes);
    $display(":assert: (%0d == 15 + 35)", sum);
    $finish;
  end
endmodule
