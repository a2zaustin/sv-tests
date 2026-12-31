// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/359


/*
:name: unary_minus_unsigned
:description: unary minus keeps the signedness of its operand
:tags: 11.4.3.1
:type: simulation elaboration parsing
*/
module top;
  parameter [1:0] P = 2'b11;
  logic [1:0] u = 2'b11;
  logic signed [1:0] s = 2'sb11;
  logic [7:0] r;

  initial begin
    // 32'hfffffffd as an unsigned value is not less than zero
    $display(":assert: ('%b' == '0')", -u < 0);
    $display(":assert: ('%b' == '0')", -P < 0);
    // the operand is extended before it is negated
    r = -u;
    $display(":assert: ('%h' == 'fd')", r);
    $display(":assert: ('%b' == '1')", -s > 0);
  end
endmodule
