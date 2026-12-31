// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/609
// Based on https://github.com/aionhw/xezim/issues/189


/*
:name: cycle_delay_parameter
:description: a cycle delay given by a parameter and followed by a parenthesized or negated operand
:tags: 16.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  parameter int N = 1;
  parameter int M = 3;
  wire go = cyc == 1;
  wire x = cyc == 2 || cyc == 3;
  wire y = 0;

  int hits = 0, fails = 0;
  // N is the delay, this is not a call of N
  cover property (@(posedge clk) go ##N (x != y)[*(M-N)] ##1 (x == y)) hits++;
  assert property (@(posedge clk) go |-> ##1 !x) else fails++;

  initial begin
    #78;
    $display(":assert: (%0d == 1)", hits);
    $display(":assert: (%0d == 1)", fails);
    $finish;
  end
endmodule
