// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3150


/*
:name: class_super_in_constraint
:description: super in a constraint names the random variable that the subclass hides
:tags: 8.15
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class base;
    rand int x;
  endclass

  class derived extends base;
    rand int x;
    constraint c {
      super.x == 5;
      x == 9;
    }
  endclass

  derived d;
  base b;
  int ok;

  initial begin
    d = new;
    b = d;
    ok = d.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 9)", d.x);
    $display(":assert: (%0d == 5)", b.x);
  end
endmodule
