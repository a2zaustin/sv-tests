// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/709


/*
:name: if_implication_operand
:description: the operand of a property if-else includes an implication
:tags: 16.12.6 16.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit a = 1, b = 0, d = 1;
  wire c = cyc < 3;

  int f_if = 0, f_else = 0;
  assert property (@(posedge clk) if (c) a[*1:2] |-> b) else f_if++;
  assert property (@(posedge clk) if (c) a |-> d else a |-> b) else f_else++;

  initial begin
    #78;
    $display(":assert: (%0d == 3)", f_if);
    $display(":assert: (%0d == 5)", f_else);
    $finish;
  end
endmodule
