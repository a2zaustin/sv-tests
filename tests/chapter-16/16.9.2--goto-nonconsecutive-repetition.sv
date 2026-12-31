// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_assert_nonconsec_rep.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: goto_nonconsecutive_repetition
:description: a goto repetition ends at its last match, a nonconsecutive one may end later
:tags: 16.9.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire go = cyc == 0;
  wire a = cyc inside {1, 3};

  int n_goto_4 = 0, n_goto_5 = 0, n_non_4 = 0, n_non_5 = 0;
  cover property (@(posedge clk) go ##1 a[->2] ##1 cyc == 4) n_goto_4++;
  cover property (@(posedge clk) go ##1 a[->2] ##1 cyc == 5) n_goto_5++;
  cover property (@(posedge clk) go ##1 a[=2] ##1 cyc == 4) n_non_4++;
  cover property (@(posedge clk) go ##1 a[=2] ##1 cyc == 5) n_non_5++;

  initial begin
    #78;
    $display(":assert: (%0d == 1)", n_goto_4);
    $display(":assert: (%0d == 0)", n_goto_5);
    $display(":assert: (%0d == 1)", n_non_4);
    $display(":assert: (%0d == 1)", n_non_5);
    $finish;
  end
endmodule
