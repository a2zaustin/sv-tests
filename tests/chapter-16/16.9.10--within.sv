// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sequence_within.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: within
:description: within requires a sequence to start and end inside another one
:tags: 16.9.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // c ##3 d matches from 0 to 3 and from 4 to 7
  wire c = cyc inside {0, 4};
  wire d = cyc inside {3, 7};
  // a ##1 b matches from 1 to 2 and from 3 to 4
  wire a = cyc inside {1, 3};
  wire b = cyc inside {2, 4};

  int hits = 0, t_hit = -1;
  cover property (@(posedge clk) (a ##1 b) within (c ##3 d))
    begin hits++; t_hit = cyc; end

  initial begin
    #78;
    $display(":assert: (%0d == 1)", hits);
    $display(":assert: (%0d == 3)", t_hit);
    $finish;
  end
endmodule
