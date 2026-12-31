// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/695


/*
:name: random_18_9_reenable_one_block
:description: enabling one constraint block after disabling all blocks of an object
:tags: 18.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int x, y;
  constraint c_one { x == 1; }
  constraint c_two { x == 2; }
  constraint c_y { y == 3; y == 4; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 0)", ok);
    o.constraint_mode(0);
    o.c_two.constraint_mode(1);
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 2)", o.x);
    $display(":assert: (%0d == 0)", o.c_one.constraint_mode());
    $display(":assert: (%0d == 1)", o.c_two.constraint_mode());
    $display(":assert: (%0d == 0)", o.c_y.constraint_mode());
  end
endmodule
