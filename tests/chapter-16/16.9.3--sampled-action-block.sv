// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/421
// Based on https://github.com/aionhw/xezim/issues/468
// Based on https://github.com/aionhw/xezim/issues/509


/*
:name: sampled_action_block
:description: $sampled in an action block returns the value from before the clock edge
:tags: 16.9.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  int q = 0;
  always @(posedge clk) q <= q + 1;

  int n_sampled = 0, n_current = 0;
  assert property (@(posedge clk) 1'b1) begin
    if ($sampled(q) == cyc) n_sampled++;
    if (q == cyc + 1) n_current++;
  end

  initial begin
    #78;
    $display(":assert: (%0d == 8)", n_sampled);
    $display(":assert: (%0d == 8)", n_current);
    $finish;
  end
endmodule
