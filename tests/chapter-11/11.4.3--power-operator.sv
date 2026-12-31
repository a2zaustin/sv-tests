// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1725
// Based on https://github.com/aionhw/xezim/issues/2028


/*
:name: power_operator_integral_rules
:description: power operator with negative exponents, and its result width
:tags: 11.4.3
:type: simulation elaboration parsing
*/
module top;
  integer zero = 0, one = 1, neg = -1, two = 2, m1 = -1, m2 = -2, m3 = -3;
  integer r;
  logic [3:0] a = 4'd2;
  logic [15:0] e = 16'd4;

  initial begin
    r = zero ** m1;
    $display(":assert: (%0d == 1)", r === 32'bx);
    r = one ** m3;
    $display(":assert: (%0d == 1)", r);
    r = neg ** m2;
    $display(":assert: (%0d == 1)", r);
    r = neg ** m3;
    $display(":assert: (%0d == -1)", r);
    r = two ** m1;
    $display(":assert: (%0d == 0)", r);
    r = zero ** zero;
    $display(":assert: (%0d == 1)", r);
    // the width is that of the first operand: 16 wraps to 0
    $display(":assert: (%0d == 4)", $bits(a ** e));
    $display(":assert: ('%h' == '0')", {a ** e});
  end
endmodule
