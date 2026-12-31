// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1233


/*
:name: array_pattern_array_valued_items
:description: whole unpacked arrays as items of an assignment pattern
:tags: 10.9.1
:type: simulation elaboration parsing
*/
module top;
  typedef int row_t[2];
  row_t p = '{1, 2}, q = '{5, 6};
  int a[2][2], k[2][2], d[2][2], f[2][2];

  function automatic row_t mk(input int x);
    return '{x, x + 1};
  endfunction

  initial begin
    a = '{p, q};
    k = '{1: p, 0: q};
    d = '{default: q};
    f = '{mk(10), mk(20)};
    $display(":assert: ([%0d, %0d, %0d, %0d] == [1, 2, 5, 6])", a[0][0], a[0][1], a[1][0], a[1][1]);
    $display(":assert: ([%0d, %0d, %0d, %0d] == [5, 6, 1, 2])", k[0][0], k[0][1], k[1][0], k[1][1]);
    $display(":assert: ([%0d, %0d, %0d, %0d] == [5, 6, 5, 6])", d[0][0], d[0][1], d[1][0], d[1][1]);
    $display(":assert: ([%0d, %0d, %0d, %0d] == [10, 11, 20, 21])", f[0][0], f[0][1], f[1][0], f[1][1]);
  end
endmodule
