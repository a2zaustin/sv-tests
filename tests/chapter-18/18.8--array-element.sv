// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/769


/*
:name: random_18_8_array_element
:description: rand_mode() of one array element and of the whole array
:tags: 18.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [7:0] a[4];
  constraint c { foreach (a[i]) if (i != 2) a[i] == i + 1; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    o.a[2] = 77;
    o.a[2].rand_mode(0);
    $display(":assert: (%0d == 0)", o.a[2].rand_mode());
    $display(":assert: (%0d == 1)", o.a[1].rand_mode());
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 1)", o.a[0]);
    $display(":assert: (%0d == 2)", o.a[1]);
    $display(":assert: (%0d == 77)", o.a[2]);
    $display(":assert: (%0d == 4)", o.a[3]);
    // without an index, all elements are affected
    o.a.rand_mode(0);
    $display(":assert: (%0d == 0)", o.a[0].rand_mode());
    $display(":assert: (%0d == 0)", o.a[3].rand_mode());
  end
endmodule
