// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/452


/*
:name: global_clocking_past_functions
:description: global clocking past sampled value functions
:tags: 16.9.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  always #5 clk = ~clk;
  global clocking @(posedge clk); endclocking

  // sampled as 0 1 1 0 0 1 0 0
  bit x = 0;
  int cyc = 0;
  logic [0:7] vec = 8'b0110_0100;
  always @(negedge clk) begin
    cyc++;
    x = vec[cyc];
  end

  int n_past = 0, n_rose = 0, n_fell = 0, n_stable = 0, n_changed = 0;
  cover property (@$global_clock $past_gclk(x)) n_past++;
  cover property (@$global_clock $rose_gclk(x)) n_rose++;
  cover property (@$global_clock $fell_gclk(x)) n_fell++;
  cover property (@$global_clock $stable_gclk(x)) n_stable++;
  cover property (@$global_clock $changed_gclk(x)) n_changed++;

  initial begin
    #78;
    $display(":assert: (%0d == 3)", n_past);
    $display(":assert: (%0d == 2)", n_rose);
    $display(":assert: (%0d == 2)", n_fell);
    $display(":assert: (%0d == 4)", n_stable);
    $display(":assert: (%0d == 4)", n_changed);
    $finish;
  end
endmodule
