// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3106


/*
:name: random_18_5_13_guard_with_error
:description: a guard subexpression decides the guard although another one reads through null
:tags: 18.5.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class state;
  int x;
endclass

class item;
  state a, b;
  rand int x, y, z;
  // FALSE && ERROR is FALSE, in either order
  constraint c_and1 { (a.x == 5 && b.x == 5) -> x == 100; }
  constraint c_and2 { (b.x == 5 && a.x == 5) -> x == 200; }
  constraint c_x { x == 7; }
  // TRUE || ERROR is TRUE, in either order
  constraint c_or1 { (a.x == 8 || b.x == 5) -> y == 3; }
  constraint c_or2 { (b.x == 5 || a.x == 8) -> z == 4; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    o.a = new;
    o.a.x = 8;
    o.b = null;
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 7)", o.x);
    $display(":assert: (%0d == 3)", o.y);
    $display(":assert: (%0d == 4)", o.z);
  end
endmodule
