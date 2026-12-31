// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2064


/*
:name: empty_match_delay
:description: an empty match next to a cycle delay takes no clock tick of its own
:tags: 16.9.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit a = 0;
  wire b = cyc == 1;
  wire c = cyc == 2;

  int lead = -1, inner = -1, range = -1, trail = -1;
  cover property (@(posedge clk) a[*0] ##1 b) lead = cyc;               // b
  cover property (@(posedge clk) b ##1 a[*0] ##1 c) inner = cyc;        // b ##1 c
  cover property (@(posedge clk) b ##1 a[*0:1] ##1 c) range = cyc;      // b ##1 c
  cover property (@(posedge clk) b ##1 a[*0]) trail = cyc;              // b ##0 1

  initial begin
    #78;
    $display(":assert: (%0d == 1)", lead);
    $display(":assert: (%0d == 2)", inner);
    $display(":assert: (%0d == 2)", range);
    $display(":assert: (%0d == 1)", trail);
    $finish;
  end
endmodule
