// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1078


/*
:name: ansi_port_inheritance
:description: ansi ports inherit direction and type from the previous port only
:tags: 23.2.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic [7:0] d, input clk, rst_n, output logic [3:0] q, r);
  initial begin
    #1;
    // clk has a direction but no type, so it is a scalar and so is rst_n
    $display(":assert: (%0d == 8)", $bits(d));
    $display(":assert: (%0d == 1)", $bits(clk));
    $display(":assert: (%0d == 1)", $bits(rst_n));
    $display(":assert: (%0d == 4)", $bits(q));
    $display(":assert: (%0d == 4)", $bits(r));
  end
endmodule

module top;
  logic [7:0] d;
  logic clk, rst_n;
  logic [3:0] q, r;

  sub u(.*);
endmodule
