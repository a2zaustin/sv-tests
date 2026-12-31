// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2412


/*
:name: case_expression_width
:description: a parenthesized case expression is evaluated at the width of the widest case item
:tags: 12.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] x;
  int carry, inverted;

  always_comb
    case ((x + 4'd4))
      5'd16: carry = 1;
      default: carry = 0;
    endcase

  always_comb
    case ((~x))
      8'hf3: inverted = 1;
      default: inverted = 0;
    endcase

  initial begin
    x = 4'd12;
    #1;
    $display(":assert: (%0d == 1)", carry);
    $display(":assert: (%0d == 1)", inverted);
  end
endmodule
