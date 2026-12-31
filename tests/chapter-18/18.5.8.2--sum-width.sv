// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/295
// Based on https://github.com/aionhw/xezim/issues/302


/*
:name: random_18_5_8_2_sum_width
:description: sum() in a constraint has the width of the elements unless a with clause widens it
:tags: 18.5.8.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [7:0] a[2];
  constraint c { a[0] == 200; }
endclass

module top;
  item o = new;
  int ok, a_wrap, a_wide;

  initial begin
    ok = o.randomize() with { a.sum() == 10; };
    a_wrap = o.a[1];
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 66)", a_wrap);
    ok = o.randomize() with { a.sum() with (int'(item)) == 210; };
    a_wide = o.a[1];
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 10)", a_wide);
    ok = o.randomize() with { a.sum() with (int'(item)) == 10; };
    $display(":assert: (%0d == 0)", ok);
  end
endmodule
