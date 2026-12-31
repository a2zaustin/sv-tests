// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1081
// Based on https://github.com/aionhw/xezim/issues/1486


/*
:name: structure_pattern_type_and_default_keys
:description: type and default keys in structure patterns, with nested members
:tags: 10.9.2
:type: simulation elaboration parsing
*/
module top;
  typedef struct { int a; byte b; int c; } mix_t;
  typedef struct { byte p; byte q; } sub_t;
  typedef struct { int a; sub_t sub; int arr[2]; } nest_t;
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } nib_t;
  typedef struct { int tag; nib_t pk; } hold_t;

  mix_t m;
  nest_t n;
  nib_t p = 8'h12;
  hold_t h;

  initial begin
    // member name, then type, then default
    m = '{c: 1, int: 2, default: 3};
    $display(":assert: ([%0d, %0d, %0d] == [2, 3, 1])", m.a, m.b, m.c);
    // default descends into nested structures and arrays
    n = '{a: 1, default: 4};
    $display(":assert: ([%0d, %0d, %0d] == [1, 4, 4])", n.a, n.sub.p, n.sub.q);
    $display(":assert: ([%0d, %0d] == [4, 4])", n.arr[0], n.arr[1]);
    // a default of the member's own type is assigned whole
    h = '{tag: 7, default: p};
    $display(":assert: (%0d == 7)", h.tag);
    $display(":assert: ('%h' == '12')", h.pk);
  end
endmodule
