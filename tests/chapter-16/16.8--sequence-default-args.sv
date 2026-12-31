// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1309


/*
:name: sequence_default_args
:description: default actual arguments of named sequences and properties
:tags: 16.8 16.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit a = 1, b = 0, c = 1;
  sequence s(x = a, y = b);
    x ##0 y;
  endsequence
  property p(x = a, y = b);
    @(posedge clk) x |-> y;
  endproperty

  int f_s = 0, f_sy = 0, f_p = 0, f_px = 0, f_py = 0;
  assert property (@(posedge clk) s()) else f_s++;          // a ##0 b
  assert property (@(posedge clk) s(.y(c))) else f_sy++;    // a ##0 c
  assert property (p()) else f_p++;                         // a |-> b
  assert property (p(b)) else f_px++;                       // b |-> b
  assert property (p(, c)) else f_py++;                     // a |-> c

  initial begin
    #48;
    $display(":assert: (%0d == 5)", f_s);
    $display(":assert: (%0d == 0)", f_sy);
    $display(":assert: (%0d == 5)", f_p);
    $display(":assert: (%0d == 0)", f_px);
    $display(":assert: (%0d == 0)", f_py);
    $finish;
  end
endmodule
