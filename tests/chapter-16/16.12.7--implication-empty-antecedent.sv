// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2643
// Based on https://github.com/aionhw/xezim/issues/2755


/*
:name: implication_empty_antecedent
:description: an empty match of the antecedent does not start the consequent
:tags: 16.12.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit a = 0, c = 1;
  int f_empty = 0, f_first = 0, f_control = 0;
  assert property (@(posedge clk) a[*0:2] |-> 1'b0) else f_empty++;
  // the empty match is the first match
  assert property (@(posedge clk) first_match(c[*0:2]) |-> 1'b0) else f_first++;
  assert property (@(posedge clk) c[*1:2] |-> 1'b0) else f_control++;

  initial begin
    #48;
    $display(":assert: (%0d == 0)", f_empty);
    $display(":assert: (%0d == 0)", f_first);
    $display(":assert: (%0d == 5)", f_control);
    $finish;
  end
endmodule
