// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/855


/*
:name: sequence_typed_arg_cast
:description: an actual argument is cast to the type of a typed sequence formal
:tags: 16.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  sequence s_typed(bit x);
    x;
  endsequence
  sequence s_untyped(untyped x);
    x;
  endsequence

  int f_typed = 0, f_untyped = 0;
  assert property (@(posedge clk) s_typed(2'b10)) else f_typed++;     // bit'(2'b10) is 0
  assert property (@(posedge clk) s_untyped(2'b10)) else f_untyped++;

  initial begin
    #48;
    $display(":assert: (%0d == 5)", f_typed);
    $display(":assert: (%0d == 0)", f_untyped);
    $finish;
  end
endmodule
