// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/361
// Based on https://github.com/aionhw/xezim-core/issues/739


/*
:name: checker_event_args
:description: event expressions as actual arguments that trigger an always_ff procedure of a checker
:tags: 17.2 17.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
checker counter(event e, output int n = 0);
  always_ff @e n <= n + 1;
endchecker

module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  int n_pos, n_neg, n_any;
  counter c_pos(posedge clk, n_pos);
  counter c_neg(negedge clk, n_neg);
  counter c_any(posedge clk or negedge clk, n_any);

  initial begin
    #78;
    $display(":assert: (%0d == 8)", n_pos);
    $display(":assert: (%0d == 7)", n_neg);
    $display(":assert: (%0d == 15)", n_any);
    $finish;
  end
endmodule
