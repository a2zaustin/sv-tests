// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2901


/*
:name: disable_procedural_assert
:description: disabling a procedural concurrent assertion clears its pending instances
:tags: 16.14.6.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit go = 0;
  initial #2 go = 1;

  int f_disabled = 0, f_other = 0;
  always @(go) begin
    a1: assert property (@(posedge clk) 1'b0) else f_disabled++;
    a2: assert property (@(posedge clk) 1'b0) else f_other++;
    disable a1;
  end

  initial begin
    #48;
    $display(":assert: (%0d == 0)", f_disabled);
    $display(":assert: (%0d == 1)", f_other);
    $finish;
  end
endmodule
