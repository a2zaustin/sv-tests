// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/29


/*
:name: random_18_5_expression_widths
:description: constraint expressions follow the usual rules for expression widths
:tags: 18.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class widths;
  rand bit [7:0] a, b, c, d, p, q;
  // the 9-bit literal widens the addition
  constraint c_wide { a == 200; a + b == 9'd300; }
  // all operands are 8 bits wide, so the addition wraps
  constraint c_wrap { c == 200; c + d == 8'd10; }
  // the operand of a cast is self-determined, so the product wraps at 8 bits
  constraint c_cast { p == 16; q inside {[1:16]}; 32'(p * q) == 0; }
endclass

module top;
  widths o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 100)", o.b);
    $display(":assert: (%0d == 66)", o.d);
    $display(":assert: (%0d == 16)", o.q);
  end
endmodule
