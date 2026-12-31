// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/25
// Based on https://github.com/aionhw/xezim/issues/70


/*
:name: format_width
:description: automatic and explicit field widths of integral formats
:tags: 21.2
:type: simulation elaboration parsing
*/
module top;
  byte sb = -5;

  initial begin
    // %d is as wide as the largest value of the type.
    $display(":assert: ('%d' == '  5')", 8'd5);
    $display(":assert: ('%d' == '         1')", 32'd1);
    $display(":assert: ('%d' == '  -5')", sb);
    $display(":assert: ('%0d' == '5')", 8'd5);
    $display(":assert: ('%5d' == '   42')", 8'd42);
    // Other radices show leading zeros.
    $display(":assert: ('%h' == '005')", 12'h5);
    $display(":assert: ('%o' == '007')", 8'd7);
    $display(":assert: ('%b' == '00101')", 5'd5);
    $display(":assert: ('%0h' == '5')", 12'h5);
    $display(":assert: ('%0b' == '101')", 5'd5);
  end
endmodule
