// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1525


/*
:name: clock_copy_before_nba
:description: a process on a continuously assigned copy of a clock runs before the nonblocking updates of the original clock
:tags: 4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic clk = 0;
  logic q = 0;
  logic s = 0;
  logic never = 0;
  logic s1, s2;
  wire clk_copy;

  assign clk_copy = clk;

  always @(posedge clk) q <= ~q;
  always @(posedge clk_copy) s <= q;

  initial wait (never);

  initial begin
    #5 clk = 1;
    #2 s1 = s;
    #3 clk = 0;
    #5 clk = 1;
    #2 s2 = s;
    $display(":assert: ('%b' == '0')", s1);
    $display(":assert: ('%b' == '1')", s2);
  end
endmodule
