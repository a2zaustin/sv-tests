// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2981
// Based on https://github.com/aionhw/xezim/issues/2982
// Based on https://github.com/aionhw/xezim/issues/2645


/*
:name: sequence_triggered
:description: triggered of a sequence instance with arguments in properties, action blocks and wait statements
:tags: 16.13.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module check(input logic clk, a);
  sequence s(x);
    @(posedge clk) x ##1 x;
  endsequence

  int n_prop = 0, n_action = 0, n_wait = 0;
  cover property (@(posedge clk) s(a).triggered) n_prop++;
  cover property (@(posedge clk) 1'b1) if (s(a).triggered) n_action++;
  initial forever begin
    wait (s(a).triggered);
    n_wait++;
    @(negedge clk);
  end
endmodule

module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {2, 3, 4};  // the sequence ends at 3 and 4
  check u(clk, a);

  initial begin
    #78;
    $display(":assert: (%0d == 2)", u.n_prop);
    $display(":assert: (%0d == 2)", u.n_action);
    $display(":assert: (%0d == 2)", u.n_wait);
    $finish;
  end
endmodule
