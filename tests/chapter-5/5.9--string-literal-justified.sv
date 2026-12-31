// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c05_lex.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: string_literal_justified
:description: a string literal assigned to a packed type of another size is right justified
:tags: 5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [31:0] wide;
  bit [7:0] narrow;
  bit [0:3][7:0] chars;

  initial begin
    wide = "ab";
    narrow = "abc";
    chars = "hi";
    $display(":assert: ('%h' == '00006162')", wide);
    $display(":assert: ('%h' == '63')", narrow);
    $display(":assert: ('%h' == '00')", chars[0]);
    $display(":assert: ('%h' == '68')", chars[2]);
    $display(":assert: ('%h' == '69')", chars[3]);
  end
endmodule
