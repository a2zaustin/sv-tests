// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/614


/*
:name: restrict_property
:description: restrict property is accepted and not checked in simulation
:tags: 16.14.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // violated at every tick
  r1: restrict property (@(posedge clk) disable iff (1'b0) cyc < 0);
  if (1) begin : g
    restrict property (@(posedge clk) 1'b0);
  end

  int passes = 0;
  assert property (@(posedge clk) cyc >= 0) passes++;

  initial begin
    #48;
    $display(":assert: (%0d == 5)", passes);
    $finish;
  end
endmodule
