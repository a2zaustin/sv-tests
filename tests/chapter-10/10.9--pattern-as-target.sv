// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3171
// Based on https://github.com/aionhw/xezim/issues/1874


/*
:name: assignment_pattern_as_target
:description: typed assignment pattern expression on the left-hand side
:tags: 10.9
:type: simulation elaboration parsing
*/
module top;
  typedef shortint trio_t[3];
  typedef struct { byte hi; byte lo; } pair_t;
  trio_t src;
  pair_t p;
  shortint a, b, c;
  byte h, l;

  initial begin
    src = '{5, 6, 7};
    trio_t'{a, b, c} = src;
    $display(":assert: ([%0d, %0d, %0d] == [5, 6, 7])", a, b, c);
    // the right-hand side is evaluated before any target is written
    trio_t'{b, c, a} = '{a, b, c};
    $display(":assert: ([%0d, %0d, %0d] == [7, 5, 6])", a, b, c);
    p = '{hi: 11, lo: 22};
    pair_t'{h, l} = p;
    $display(":assert: ([%0d, %0d] == [11, 22])", h, l);
  end
endmodule
