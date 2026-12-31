// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/25
// Based on https://github.com/aionhw/xezim/issues/1347


/*
:name: format_unknown
:description: display of digits with x and z bits
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  initial begin
    $display(":assert: ('%h' == 'axz5')", 16'b1010_xxxx_zzzz_0101);
    $display(":assert: ('%h' == 'XZX')", 12'b1x10_zz01_xz11);
    $display(":assert: ('%o' == '5xZX')", 12'b101_xxx_1z0_xzz);
    $display(":assert: ('%b' == '10xz')", 4'b10xz);
    $display(":assert: ('%0d' == 'x')", 4'bxxxx);
    $display(":assert: ('%0d' == 'z')", 4'bzzzz);
    $display(":assert: ('%0d' == 'X')", 4'b1x0z);
    $display(":assert: ('%0d' == 'Z')", 4'b10z0);
  end
endmodule
