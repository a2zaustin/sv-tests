// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2649


/*
:name: procedural_assert_loop_variable
:description: a procedural concurrent assertion captures the value of an automatic loop variable
:tags: 16.14.6.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  logic [3:0] a = 4'b0101;
  int passes [4] = '{0, 0, 0, 0};
  int fails [4] = '{0, 0, 0, 0};
  always @(posedge clk)
    for (int i = 0; i < 4; i++)
      assert property (a[i]) passes[i]++; else fails[i]++;

  initial begin
    #48;
    $display(":assert: (%0d == 5)", passes[0]);
    $display(":assert: (%0d == 0)", passes[1]);
    $display(":assert: (%0d == 5)", passes[2]);
    $display(":assert: (%0d == 0)", passes[3]);
    $display(":assert: (%0d == 0)", fails[0]);
    $display(":assert: (%0d == 5)", fails[1]);
    $display(":assert: (%0d == 0)", fails[2]);
    $display(":assert: (%0d == 5)", fails[3]);
    $finish;
  end
endmodule
