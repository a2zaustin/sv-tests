// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2835


/*
:name: match_call_or
:description: both operands of a sequence or call their attached subroutines when they match at the same tick
:tags: 16.11 16.9.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {1, 2};
  wire b = cyc inside {2, 3};

  int n_a = 0, n_b = 0, n_pass = 0;
  function void hit_a(); n_a++; endfunction
  function void hit_b(); n_b++; endfunction
  cover property (@(posedge clk) (a, hit_a()) or (b, hit_b())) n_pass++;

  initial begin
    #48;
    $display(":assert: (%0d == 2)", n_a);
    $display(":assert: (%0d == 2)", n_b);
    $display(":assert: (%0d == 3)", n_pass);
    $finish;
  end
endmodule
