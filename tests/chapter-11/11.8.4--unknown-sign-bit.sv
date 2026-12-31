// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2028
// Based on https://github.com/aionhw/xezim/issues/1874


/*
:name: signed_unknown_sign_bit
:description: sign extension of values whose sign bit is x or z
:tags: 11.8.4
:type: simulation elaboration parsing
*/
module top;
  logic signed [3:0] sx = 4'bx001, sz = 4'bz001;
  logic        [3:0] ux = 4'bx001;
  logic        [7:0] r;

  initial begin
    r = sx;
    $display(":assert: ('%b' == 'xxxxx001')", r);
    r = sz;
    $display(":assert: ('%b' == 'zzzzz001')", r);
    r = ux;
    $display(":assert: ('%b' == '0000x001')", r);
    r = sx + 8'sd1;
    $display(":assert: ('%b' == 'xxxxxxxx')", r);
  end
endmodule
