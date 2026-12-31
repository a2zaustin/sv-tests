// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/343


/*
:name: instance_array_2d
:description: two-dimensional array of instances with a vector connection
:tags: 23.3.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic [1:0] d, output logic [1:0] q);
  assign q = d;
endmodule

module top;
  logic [7:0] d;
  wire [7:0] q;

  sub u[1:0][1:0](.d(d), .q(q));

  initial begin
    d = 8'b10_00_11_01;
    #1;
    // the right-most dimension is iterated first
    $display(":assert: (%0d == 1)", u[0][0].d);
    $display(":assert: (%0d == 3)", u[0][1].d);
    $display(":assert: (%0d == 0)", u[1][0].d);
    $display(":assert: (%0d == 2)", u[1][1].d);
    $display(":assert: ('%b' == '10001101')", q);
  end
endmodule
