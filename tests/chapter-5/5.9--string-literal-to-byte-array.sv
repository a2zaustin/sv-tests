// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3119


/*
:name: string_literal_to_byte_array
:description: a string literal assigned to an unpacked array of bytes is left justified
:tags: 5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  byte a[0:4] = "hi";
  byte b[0:3];
  byte c[2:0];

  initial begin
    b = "yo";
    c = "\t\n!";
    $display(":assert: (%0d == 104)", a[0]);
    $display(":assert: (%0d == 105)", a[1]);
    $display(":assert: (%0d == 0)", a[2]);
    $display(":assert: (%0d == 121)", b[0]);
    $display(":assert: (%0d == 111)", b[1]);
    $display(":assert: (%0d == 9)", c[2]);
    $display(":assert: (%0d == 10)", c[1]);
    $display(":assert: (%0d == 33)", c[0]);
  end
endmodule
