// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1866
// Based on https://github.com/aionhw/xezim/issues/2027


/*
:name: inside_unknown_operand
:description: inside with x bits in the operands, and with an array in the set
:tags: 11.4.13
:type: simulation elaboration parsing
*/
module top;
  logic [3:0] a = 4'bxxxx, b = 4'b1x01, c = 4'd13;
  int m[2][2] = '{'{1, 2}, '{3, 4}};
  int three = 3, nine = 9;

  initial begin
    // no match, but at least one comparison is x
    $display(":assert: ('%b' == 'x')", a inside {4'd3});
    $display(":assert: ('%b' == 'x')", b inside {4'd3, 4'd13});
    // a known bit differs
    $display(":assert: ('%b' == '0')", b inside {4'd1});
    // x and z bits in the set are do-not-care
    $display(":assert: ('%b' == '1')", c inside {4'b1x01});
    $display(":assert: ('%b' == '1')", a inside {4'd3, 4'bzzzz});
    // arrays are searched element by element
    $display(":assert: ('%b' == '1')", three inside {m});
    $display(":assert: ('%b' == '0')", nine inside {m});
  end
endmodule
