// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/363


/*
:name: first_match_item
:description: first_match discards later matches and runs its match items
:tags: 16.9.8 16.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc == 0;
  wire b = cyc inside {1, 2, 3};
  wire c = cyc == 1;

  property p_item(int v);
    int x;
    first_match(a ##[1:3] b, x = cyc) |-> x == v;
  endproperty

  int f_all = 0, f_first = 0, f_one = 0, f_two = 0;
  assert property (@(posedge clk) a ##[1:3] b |-> c) else f_all++;
  assert property (@(posedge clk) first_match(a ##[1:3] b) |-> c) else f_first++;
  assert property (@(posedge clk) p_item(1)) else f_one++;
  assert property (@(posedge clk) p_item(2)) else f_two++;

  initial begin
    #78;
    $display(":assert: (%0d == 1)", f_all);
    $display(":assert: (%0d == 0)", f_first);
    $display(":assert: (%0d == 0)", f_one);
    $display(":assert: (%0d == 1)", f_two);
    $finish;
  end
endmodule
