// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2085


/*
:name: inferred_clock_default
:description: $inferred_clock as the default argument of a property
:tags: 16.14.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  default clocking @(posedge clk); endclocking
  property p(e, event c = $inferred_clock);
    @(c) e;
  endproperty

  int passes = 0, fails = 0;
  assert property (p(cyc[0])) passes++; else fails++;

  initial begin
    #78;
    $display(":assert: (%0d == 4)", passes);
    $display(":assert: (%0d == 4)", fails);
    $finish;
  end
endmodule
