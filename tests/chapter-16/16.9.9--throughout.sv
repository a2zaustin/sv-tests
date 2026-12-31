// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sequence_sexpr_throughout.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: throughout
:description: throughout requires a condition at every tick of a sequence
:tags: 16.9.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {0, 4};
  wire b = cyc inside {3, 7};
  wire en = cyc != 6;

  int n_plain = 0, n_cond = 0;
  cover property (@(posedge clk) a ##3 b) n_plain++;
  cover property (@(posedge clk) en throughout (a ##3 b)) n_cond++;

  initial begin
    #78;
    $display(":assert: (%0d == 2)", n_plain);
    $display(":assert: (%0d == 1)", n_cond);
    $finish;
  end
endmodule
