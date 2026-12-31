// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1155
// Based on https://github.com/aionhw/xezim-core/issues/223


/*
:name: abort_properties
:description: asynchronous and synchronous abort properties
:tags: 16.12.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc == 1;
  wire s = cyc == 2;
  bit r = 0;
  initial begin
    #17 r = 1;  // between ticks 1 and 2, not seen at any clock tick
    #1 r = 0;
  end

  int f_accept = 0, f_reject = 0, f_sync_accept = 0, f_sync_reject = 0, f_sync_tick = 0;
  assert property (@(posedge clk) accept_on (r) a |-> ##2 1'b0) else f_accept++;
  assert property (@(posedge clk) reject_on (r) a |-> ##2 1'b1) else f_reject++;
  assert property (@(posedge clk) sync_accept_on (r) a |-> ##2 1'b0) else f_sync_accept++;
  assert property (@(posedge clk) sync_reject_on (r) a |-> ##2 1'b1) else f_sync_reject++;
  assert property (@(posedge clk) sync_accept_on (s) a |-> ##2 1'b0) else f_sync_tick++;

  initial begin
    #78;
    $display(":assert: (%0d == 0)", f_accept);
    $display(":assert: (%0d == 1)", f_reject);
    $display(":assert: (%0d == 1)", f_sync_accept);
    $display(":assert: (%0d == 0)", f_sync_reject);
    $display(":assert: (%0d == 0)", f_sync_tick);
    $finish;
  end
endmodule
