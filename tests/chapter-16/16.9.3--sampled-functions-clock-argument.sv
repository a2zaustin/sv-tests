// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/363
// Based on https://github.com/aionhw/xezim/issues/652
// Based on https://github.com/aionhw/xezim/issues/3191


/*
:name: sampled_functions_clock_argument
:description: sampled value functions with a clocking event other than the clock of the assertion
:tags: 16.9.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // rises at 12, where cyc is 1, and at 52, where cyc is 5; falls at 42, where cyc is 4
  bit slow = 0;
  initial begin
    #12 slow = 1;
    #30 slow = 0;
    #10 slow = 1;
  end

  int f_past = 0, f_any = 0, f_changed = 0, passes = 0;
  assert property (@(posedge clk) $past(cyc, 1, , @(posedge slow))
      == (cyc == 0 ? 0 : cyc < 5 ? 1 : 5)) passes++; else f_past++;
  assert property (@(posedge clk) $past(cyc, 1, 1'b1, @slow)
      == (cyc == 0 ? 0 : cyc < 4 ? 1 : cyc == 4 ? 4 : 5)) else f_any++;
  assert property (@(posedge clk) $changed(cyc, @(posedge slow))
      == (cyc inside {2, 3, 4, 6, 7})) else f_changed++;

  initial begin
    #78;
    $display(":assert: (%0d == 8)", passes);
    $display(":assert: (%0d == 0)", f_past);
    $display(":assert: (%0d == 0)", f_any);
    $display(":assert: (%0d == 0)", f_changed);
    $finish;
  end
endmodule
