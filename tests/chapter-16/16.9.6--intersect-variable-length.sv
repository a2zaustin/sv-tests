// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sequence_intersect_varlen.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: intersect_variable_length
:description: intersect requires both sequences to end at the same tick
:tags: 16.9.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc == 0;
  wire b = cyc inside {1, 3};
  wire d = cyc inside {2, 3};

  int n_match = 0, t_match = -1, n_none = 0;
  // the first operand ends at 1 and 3, the second one at 2 and 3
  cover property (@(posedge clk) (a ##[1:3] b) intersect (a ##[2:5] d))
    begin n_match++; t_match = cyc; end
  // the first operand ends at 1 only
  cover property (@(posedge clk) (a ##[1:2] b) intersect (a ##[2:3] d)) n_none++;

  initial begin
    #78;
    $display(":assert: (%0d == 1)", n_match);
    $display(":assert: (%0d == 3)", t_match);
    $display(":assert: (%0d == 0)", n_none);
    $finish;
  end
endmodule
