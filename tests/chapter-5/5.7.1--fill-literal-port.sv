// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/540


/*
:name: fill_literal_port
:description: an unbased unsized literal connected to an input port takes the width of the port
:tags: 5.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child (input logic [7:0] a, output logic [7:0] y, output int width);
  assign y = a;
  assign width = $bits(a);
endmodule

module top;
  logic [7:0] y0, y1;
  int w0, w1;

  child u0 (.a('0), .y(y0), .width(w0));
  child u1 (.a('1), .y(y1), .width(w1));

  initial begin
    #1;
    $display(":assert: ('%b' == '00000000')", y0);
    $display(":assert: ('%b' == '11111111')", y1);
    $display(":assert: ('%b' == '11111111')", u1.a);
    $display(":assert: (%0d == 8)", w0);
    $display(":assert: (%0d == 8)", w1);
  end
endmodule
