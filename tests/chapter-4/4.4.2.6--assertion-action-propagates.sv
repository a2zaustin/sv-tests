// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2530


/*
:name: assertion_action_propagates
:description: a write in an assertion action block reaches its readers in the same time slot
:tags: 4.4.2.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic clk = 0;
  logic err = 0;
  int hits = 0;
  wire [7:0] seen = {7'd0, err} + 8'd1;

  assert property (@(posedge clk) 0)
  else err = 1;

  always @(posedge err) hits++;

  initial begin
    #5 clk = 1;
    #4;
    $display(":assert: ('%b' == '1')", err);
    $display(":assert: (%0d == 2)", seen);
    $display(":assert: (%0d == 1)", hits);
  end
endmodule
