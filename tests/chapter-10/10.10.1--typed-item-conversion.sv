// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/393


/*
:name: unpacked_concat_typed_item_conversion
:description: items of a typed pattern take its element type before the concatenation is formed
:tags: 10.10.1
:type: simulation elaboration parsing
*/
module top;
  typedef bit [3:0] nibbles_t[2];
  int a[3], b[3];
  assign a = {nibbles_t'{31, 18}, 40};

  initial begin
    b = {40, nibbles_t'{31, 18}};
    #1;
    $display(":assert: ([%0d, %0d, %0d] == [15, 2, 40])", a[0], a[1], a[2]);
    $display(":assert: ([%0d, %0d, %0d] == [40, 15, 2])", b[0], b[1], b[2]);
  end
endmodule
