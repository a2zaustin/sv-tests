// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1868
// Based on https://github.com/aionhw/xezim/issues/179


/*
:name: not_property
:description: not negates the result of a property, also when a boolean is x or a sequence does not match
:tags: 16.12.3 16.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;
  logic [3:0] d;  // x at ticks 0 to 2, then 0, and 1 from tick 5
  always #5 clk = ~clk;
  always @(negedge clk) begin
    cyc++;
    if (cyc == 3) d = 0;
    if (cyc == 5) d = 1;
  end
  wire a = cyc inside {1, 4};
  wire b = cyc == 2;

  int f_not = 0, f_bang = 0, f_seq = 0;
  assert property (@(posedge clk) not (d != 0)) else f_not++;
  assert property (@(posedge clk) !(d != 0)) else f_bang++;
  assert property (@(posedge clk) not (a ##1 b)) else f_seq++;

  initial begin
    #78;
    $display(":assert: (%0d == 3)", f_not);
    $display(":assert: (%0d == 6)", f_bang);
    $display(":assert: (%0d == 1)", f_seq);
    $finish;
  end
endmodule
