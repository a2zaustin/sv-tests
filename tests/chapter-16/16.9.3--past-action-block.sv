// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/364


/*
:name: past_action_block
:description: $past in an action block uses the clock of the assertion
:tags: 16.9.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  int hits = 0;
  // at every tick except the first one
  assert property (@(posedge clk) 1'b1) if ($past(cyc) == cyc - 1) hits++;

  initial begin
    #78;
    $display(":assert: (%0d == 7)", hits);
    $finish;
  end
endmodule
