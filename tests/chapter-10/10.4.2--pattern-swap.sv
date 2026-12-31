// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1199


/*
:name: nonblocking_pattern_swap
:description: nonblocking assignment of a pattern to a whole unpacked array and structure
:tags: 10.4.2
:type: simulation elaboration parsing
*/
module top;
  typedef struct { int x; int y; } pt_t;
  int a[2] = '{1, 2};
  pt_t s = '{x: 3, y: 4};

  initial begin
    a <= '{a[1], a[0]};
    s <= '{x: s.y, y: s.x};
    $display(":assert: ([%0d, %0d, %0d, %0d] == [1, 2, 3, 4])", a[0], a[1], s.x, s.y);
    #1 $display(":assert: ([%0d, %0d, %0d, %0d] == [2, 1, 4, 3])", a[0], a[1], s.x, s.y);
  end
endmodule
