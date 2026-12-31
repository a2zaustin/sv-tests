// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/218


/*
:name: random_18_5_14_soft_with_hard
:description: a soft constraint holds unless it contradicts a hard one
:tags: 18.5.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int a, b, c;
  constraint hard { a > 10; b >= 0; c inside {[10:15]}; }
  constraint prefer { soft a == 5; soft b == 6; soft c inside {[1:10]}; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d > 10)", o.a);
    $display(":assert: (%0d == 6)", o.b);
    $display(":assert: (%0d == 10)", o.c);
  end
endmodule
