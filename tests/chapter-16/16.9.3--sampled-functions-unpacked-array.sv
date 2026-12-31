// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1502


/*
:name: sampled_functions_unpacked_array
:description: $changed, $stable and $past of a whole unpacked array
:tags: 16.9.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;
  logic [3:0] m [2] = '{0, 0};
  always #5 clk = ~clk;
  // m changes before every odd tick
  always @(negedge clk) begin
    cyc++;
    if (cyc[0]) m[1]++;
  end

  int passes = 0, f_changed = 0, f_stable = 0, f_past = 0;
  assert property (@(posedge clk) $changed(m) == cyc[0]) passes++; else f_changed++;
  assert property (@(posedge clk) $stable(m) == !cyc[0]) else f_stable++;
  assert property (@(posedge clk) (m == $past(m)) == !cyc[0]) else f_past++;

  initial begin
    #78;
    $display(":assert: (%0d == 8)", passes);
    $display(":assert: (%0d == 0)", f_changed);
    $display(":assert: (%0d == 0)", f_stable);
    $display(":assert: (%0d == 0)", f_past);
    $finish;
  end
endmodule
