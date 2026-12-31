// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/500


/*
:name: bitwise_op_signed_operands
:description: bitwise operators on signed operands give a signed result
:tags: 11.4.8
:type: simulation elaboration parsing
*/
module top;
  int j = 7;
  logic signed [15:0] s = -16'sd50;
  longint r;

  initial begin
    r = (j & 255) + (s + 1);
    $display(":assert: (%0d == -42)", r);
    r = (j | 0) + (s + 1);
    $display(":assert: (%0d == -42)", r);
    r = (j ^ 0) + (s + 1);
    $display(":assert: (%0d == -42)", r);
    $display(":assert: ('%b' == '1')", ((j - 8) & 255) - 300 < 0);
    // one unsigned operand: s is zero-extended to 64 bits
    r = (j & 32'd255) + (s + 1);
    $display(":assert: (%0d == 65494)", r);
  end
endmodule
