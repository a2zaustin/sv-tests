// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/181


/*
:name: disable_iff_cancels_pending
:description: disable iff cancels a pending attempt even between two clock ticks
:tags: 16.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc == 1;
  bit rst = 0;
  initial begin
    #17 rst = 1;  // not seen at any clock tick
    #1 rst = 0;
  end

  int f_disable = 0, f_plain = 0;
  assert property (@(posedge clk) disable iff (rst) a |=> 1'b0) else f_disable++;
  assert property (@(posedge clk) a |=> 1'b0) else f_plain++;

  initial begin
    #48;
    $display(":assert: (%0d == 0)", f_disable);
    $display(":assert: (%0d == 1)", f_plain);
    $finish;
  end
endmodule
