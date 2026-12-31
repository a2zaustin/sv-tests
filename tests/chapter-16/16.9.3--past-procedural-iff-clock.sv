// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3244


/*
:name: past_procedural_iff_clock
:description: $past in a procedure infers the event control including its iff condition
:tags: 16.9.3 16.14.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire en = cyc inside {2, 5, 6};
  int runs = 0, last = 0, hits = 0;
  always @(posedge clk iff en) begin
    if (runs > 0 && $past(cyc) == last) hits++;
    last = cyc;
    runs++;
  end

  initial begin
    #78;
    $display(":assert: (%0d == 3)", runs);
    $display(":assert: (%0d == 2)", hits);
    $finish;
  end
endmodule
