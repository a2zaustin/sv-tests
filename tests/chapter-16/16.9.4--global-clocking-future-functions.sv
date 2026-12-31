// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/547


/*
:name: global_clocking_future_functions
:description: global clocking future sampled value functions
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

  // the last tick has no successor before the simulation ends
  int n_future = 0, n_rising = 0, n_falling = 0, n_steady = 0, n_changing = 0;
  cover property (@$global_clock $future_gclk(x)) n_future++;
  cover property (@$global_clock $rising_gclk(x)) n_rising++;
  cover property (@$global_clock $falling_gclk(x)) n_falling++;
  cover property (@$global_clock $steady_gclk(x)) n_steady++;
  cover property (@$global_clock $changing_gclk(x)) n_changing++;

  initial begin
    #78;
    $display(":assert: (%0d == 3)", n_future);
    $display(":assert: (%0d == 2)", n_rising);
    $display(":assert: (%0d == 2)", n_falling);
    $display(":assert: (%0d == 3)", n_steady);
    $display(":assert: (%0d == 4)", n_changing);
    $finish;
  end
endmodule
