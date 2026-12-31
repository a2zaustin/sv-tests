// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1692


/*
:name: repetition_operand
:description: a repetition applies to the whole expression before it
:tags: 16.9.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // equal at ticks 1, 2, 4 and 5
  logic [0:7] av = 8'b0011_0101;
  logic [0:7] bv = 8'b1010_0110;
  wire a = av[cyc];
  wire b = bv[cyc];

  int n_two = 0, n_plus = 0, n_goto = 0, fails = 0;
  cover property (@(posedge clk) a == b [*2]) n_two++;                // from 1 and 4
  cover property (@(posedge clk) a == b [+] ##1 a != b) n_plus++;     // from 1, 2, 4 and 5
  cover property (@(posedge clk) cyc == 0 ##1 a == b [->3] ##1 a == b) n_goto++; // ends at 5
  assert property (@(posedge clk) a == b [*2] |-> 1'b0) else fails++;

  initial begin
    #78;
    $display(":assert: (%0d == 2)", n_two);
    $display(":assert: (%0d == 4)", n_plus);
    $display(":assert: (%0d == 1)", n_goto);
    $display(":assert: (%0d == 2)", fails);
    $finish;
  end
endmodule
