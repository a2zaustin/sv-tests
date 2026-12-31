// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1978


/*
:name: if_unknown_condition
:description: an if or do-while condition that is x or z counts as false
:tags: 12.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic clk = 0;
  logic r;
  int clocked, plain, highz, passes;

  always @(posedge clk)
    if (!r) clocked = 1;
    else clocked = 2;

  initial begin
    if (r) plain = 1;
    else plain = 2;
    if (1'bz) highz = 1;
    else highz = 2;
    passes = 0;
    do passes++; while (r && passes < 8);
    #1 clk = 1;
    #1;
    $display(":assert: (%0d == 2)", clocked);
    $display(":assert: (%0d == 2)", plain);
    $display(":assert: (%0d == 2)", highz);
    $display(":assert: (%0d == 1)", passes);
  end
endmodule
