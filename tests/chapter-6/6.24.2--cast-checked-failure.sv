// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638
// Based on https://github.com/aionhw/xezim/issues/3233


/*
:name: cast_checked_failure
:description: a failed $cast function call returns 0 and leaves the destination unchanged
:tags: 6.24.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum int {NEG = -1, TWO = 2, SEVEN = 7} val_e;
  typedef struct { val_e m; } rec_t;
  class base; endclass
  class left extends base; endclass
  class right extends base; endclass

  val_e a [2];
  rec_t s;
  base b;
  left l;
  left kept;
  right r = new;
  int ok0, ok1, ok2, ok3;

  initial begin
    ok0 = $cast(a[1], 7);
    ok1 = $cast(a[1], 3);
    ok2 = $cast(s.m, -1);
    l = new;
    kept = l;
    b = r;
    ok3 = $cast(l, b);
    $display(":assert: (%0d == 1)", ok0);
    $display(":assert: (%0d == 0)", ok1);
    $display(":assert: (%0d == 7)", a[1]);
    $display(":assert: (%0d == 1)", ok2);
    $display(":assert: (%0d == -1)", s.m);
    $display(":assert: (%0d == 0)", ok3);
    $display(":assert: (%0d == 1)", l == kept);
  end
endmodule
