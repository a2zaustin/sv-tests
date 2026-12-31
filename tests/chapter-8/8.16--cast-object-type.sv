// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712
// Based on https://github.com/aionhw/xezim/issues/3096


/*
:name: class_cast_object_type
:description: $cast of a base handle depends on the type of the object and leaves the target alone on failure
:tags: 8.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class base;
  endclass

  class left extends base;
    int v = 3;
  endclass

  class left_sub extends left;
  endclass

  class right extends base;
  endclass

  base b;
  left l, l_ok;
  left_sub ls;
  right r;
  int same, sub, wrong, up, null_ok;

  initial begin
    l = new;
    l_ok = l;
    r = new;
    ls = new;
    ls.v = 4;

    b = r;
    wrong = $cast(l, b);
    $display(":assert: (%0d == 0)", wrong);
    $display(":assert: (%0d == 1)", l == l_ok);

    b = ls;
    sub = $cast(l, b);
    $display(":assert: (%0d == 1)", sub);
    $display(":assert: (%0d == 4)", l.v);

    b = l_ok;
    up = $cast(ls, b);
    same = $cast(l, b);
    $display(":assert: (%0d == 0)", up);
    $display(":assert: (%0d == 1)", same);
    $display(":assert: (%0d == 3)", l.v);

    null_ok = $cast(l, null);
    $display(":assert: (%0d == 1)", null_ok);
    $display(":assert: (%0d == 1)", l == null);
  end
endmodule
