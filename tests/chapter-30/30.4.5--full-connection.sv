// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/692


/*
:name: path_full_connection
:description: a full connection path delays every bit of a vector driven bit by bit
:tags: 30.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b, output [1:0] y);
  buf (y[0], a);
  assign y[1] = b;
  specify
    (a, b *> y) = 5;
  endspecify
endmodule

module top;
  logic a, b;
  wire [1:0] y;

  cell_t u (a, b, y);

  initial begin
    a = 0; b = 0;
    #20 a = 1;
    #4 $display(":assert: ('%b' == '00')", y);
    #2 $display(":assert: ('%b' == '01')", y);
    #14 b = 1;
    #4 $display(":assert: ('%b' == '01')", y);
    #2 $display(":assert: ('%b' == '11')", y);
  end
endmodule
