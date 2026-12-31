// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3095
// Based on https://github.com/aionhw/xezim/issues/3190


/*
:name: default_disable_iff_scopes
:description: default disable iff extends to nested modules and is overridden in a generate block
:tags: 16.15
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  bit rst = 1;
  default disable iff (rst);

  int f_outer = 0, f_first = 0, f_second = 0;
  assert property (@(posedge clk) 1'b0) else f_outer++;

  module nested;
    bit rst = 0;  // the default of the outer module does not refer to this
    int fails = 0;
    assert property (@(posedge clk) 1'b0) else fails++;
  endmodule
  nested n();

  if (1) begin : g
    bit off = 0;
    // the default applies to the whole block
    assert property (@(posedge clk) 1'b0) else f_first++;
    default disable iff (off);
    assert property (@(posedge clk) 1'b0) else f_second++;
  end

  initial begin
    #48;
    $display(":assert: (%0d == 0)", f_outer);
    $display(":assert: (%0d == 0)", n.fails);
    $display(":assert: (%0d == 5)", f_first);
    $display(":assert: (%0d == 5)", f_second);
    $finish;
  end
endmodule
