// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_setuphold.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: timing_delayed_signals
:description: the delayed signals of $setuphold follow the original signals
:tags: 31.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input clk, input d, output reg q);
  wire dclk, dd;
  reg notifier;
  specify
    $setuphold(posedge clk, d, 2, 1, notifier, , , dclk, dd);
  endspecify
  // only the delayed signals are used
  always @(posedge dclk) q <= dd;
endmodule

module top;
  logic clk = 0, d = 0;
  wire q;

  cell_t u (clk, d, q);

  initial begin
    #10 d = 1;
    #10 clk = 1;
    #5 $display(":assert: ('%b' == '11')", {u.dclk, u.dd});
    $display(":assert: ('%b' == '1')", q);
    clk = 0;
    #5 d = 0;
    #5 $display(":assert: ('%b' == '00')", {u.dclk, u.dd});
    $display(":assert: ('%b' == '1')", q);
    clk = 1;
    #5 $display(":assert: ('%b' == '0')", q);
  end
endmodule
