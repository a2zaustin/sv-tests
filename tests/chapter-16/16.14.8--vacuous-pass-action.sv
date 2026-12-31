// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/445
// Based on https://github.com/aionhw/xezim/issues/508


/*
:name: vacuous_pass_action
:description: pass actions of nested and combined implications after $assertvacuousoff
:tags: 16.14.8 20.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // only nonvacuous successes execute the pass action
  initial $assertvacuousoff;

  bit b = 1, z = 0;
  wire a = cyc[0];
  wire c = cyc[1];

  int n_impl = 0, n_nested = 0, n_or = 0, n_or_fail = 0;
  assert property (@(posedge clk) a |-> b) n_impl++;                    // a
  assert property (@(posedge clk) c |-> (a |-> b)) n_nested++;          // a && c
  assert property (@(posedge clk) (a |-> b) or (c |-> b)) n_or++;       // a || c
  // succeeds at ticks 0 to 2 and 4 to 6, vacuously at 0 and 4
  assert property (@(posedge clk) (a |-> z) or (c |-> z)) n_or_fail++;

  initial begin
    #78;
    $display(":assert: (%0d == 4)", n_impl);
    $display(":assert: (%0d == 2)", n_nested);
    $display(":assert: (%0d == 6)", n_or);
    $display(":assert: (%0d == 4)", n_or_fail);
    $finish;
  end
endmodule
