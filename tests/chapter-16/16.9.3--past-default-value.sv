// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/403
// Based on https://github.com/aionhw/xezim/issues/3246


/*
:name: past_default_value
:description: sampled value functions use the default sampled value before the first clock tick
:tags: 16.9.3 16.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  int k = 7;
  logic u;
  bit r = 0;
  // before the first tick, but this does not change the default sampled values
  initial begin
    k = 9;
    u = 1;
    r = 1;
  end

  int f_past = 0, f_x = 0, f_rose = 0, f_second = 0;
  assert property (@(posedge clk) $past(k) == (cyc == 0 ? 7 : 9)) else f_past++;
  assert property (@(posedge clk) $past(u) === (cyc == 0 ? 1'bx : 1'b1)) else f_x++;
  assert property (@(posedge clk) $rose(r) == (cyc == 0)) else f_rose++;
  assert property (@(posedge clk) $past(k, 2) == (cyc < 2 ? 7 : 9)) else f_second++;

  initial begin
    #48;
    $display(":assert: (%0d == 0)", f_past);
    $display(":assert: (%0d == 0)", f_x);
    $display(":assert: (%0d == 0)", f_rose);
    $display(":assert: (%0d == 0)", f_second);
    $finish;
  end
endmodule
