// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/528
// Based on https://github.com/aionhw/xezim/issues/2048
// Based on https://github.com/aionhw/xezim/issues/810


/*
:name: expression_operand_widths
:description: operand widths of comparisons, conditional and logical operators
:tags: 11.6.1
:type: simulation elaboration parsing
*/
module top;
  logic [7:0] x = 8'd200, y = 8'd100;
  logic [8:0] s = 9'd300;
  logic c = 1;
  logic signed [1:0] n2 = 2'sb11;
  logic signed [2:0] n3 = 3'sb000;

  function automatic logic is_set(input logic [7:0] v);
    return v == 8'd200;
  endfunction

  initial begin
    // comparison operands are extended to the wider one
    $display(":assert: (%0d == 1)", s === x + y);
    $display(":assert: (%0d == 1)", (x + y) > 290);
    // a concatenation operand is self-determined
    $display(":assert: ('%h' == '2c')", {x + y});
    // ?: is as wide as its wider operand
    $display(":assert: ('%h' == 'aa0f')", {8'haa, (c ? 4'hf : 8'h00)});
    $display(":assert: ('%b' == '1')", ^(c ? n2 : n3));
    // the operands of || and && are self-determined
    $display(":assert: ('%b' == '0')", ~is_set(x) || 1'b0);
    $display(":assert: ('%b' == '0')", ~is_set(x) && 1'b1);
  end
endmodule
