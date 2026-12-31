// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1344
// Based on https://github.com/aionhw/xezim/issues/1278


/*
:name: integral_operand_of_real_operator
:description: integral operand of a real operator is self-determined and then converted
:tags: 11.8.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  localparam int unsigned UP = 1;
  int a = 7, b = 2;
  logic [7:0] x = 8'd200, y = 8'd100;
  real half = 3.5, one = 1.0, big = 18446744073709551615.0, r;

  initial begin
    // integer division gives 3
    $display(":assert: ('%b' == '0')", half == a / b);
    $display(":assert: ('%b' == '0')", 3.5 == 7 / 2);
    // the 8-bit sum wraps to 44
    r = 0.5 + (x + y);
    $display(":assert: (%0.1f == 44.5)", r);
    // the unsigned negation is 4294967295
    $display(":assert: ('%b' == '1')", -UP > 1.0);
    // an unbased unsized literal is one bit wide
    $display(":assert: ('%b' == '1')", one == '1);
    $display(":assert: ('%b' == '0')", big == '1);
  end
endmodule
