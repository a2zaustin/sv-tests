// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1345
// Based on https://github.com/aionhw/xezim/issues/2448
// Based on https://github.com/aionhw/xezim/issues/2566


/*
:name: cond_op_ambiguous_condition
:description: conditional operator with x bits in the condition
:tags: 11.4.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic sel = 1'bx;
  logic [3:0] part = 4'b0x01;
  logic [3:0] a = 4'b1010, b = 4'b1001, r;
  string s1 = "abc", s2 = "abd", s3 = "abc", s;
  real x = 5.0, y = 7.0, z;

  initial begin
    // integral operands are merged bit by bit
    r = sel ? a : b;
    $display(":assert: ('%b' == '10xx')", r);
    // a known 1 makes the condition true
    r = part ? a : b;
    $display(":assert: ('%b' == '1010')", r);
    // different nonintegral operands give the default value of the type
    s = sel ? s1 : s2;
    $display(":assert: (%0d == 0)", s.len());
    z = sel ? x : y;
    $display(":assert: (%0.1f == 0.0)", z);
    // equal operands are returned
    s = sel ? s1 : s3;
    $display(":assert: ('%s' == 'abc')", s);
  end
endmodule
