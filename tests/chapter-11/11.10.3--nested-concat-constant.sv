// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/512
// Based on https://github.com/aionhw/xezim/issues/2029


/*
:name: empty_string_nested_concat_constant
:description: empty string literal in nested concatenations of a constant expression
:tags: 11.10.3
:type: simulation elaboration parsing
*/
module top;
  localparam int W = $bits("");
  localparam bit [15:0] A = {"A", ""};
  localparam bit [23:0] B = {8'h42, {"A", ""}};
  localparam bit [23:0] C = {8'h42, ({"", "A"})};

  initial begin
    $display(":assert: (%0d == 8)", W);
    $display(":assert: ('%h' == '4100')", A);
    $display(":assert: ('%h' == '424100')", B);
    $display(":assert: ('%h' == '420041')", C);
  end
endmodule
