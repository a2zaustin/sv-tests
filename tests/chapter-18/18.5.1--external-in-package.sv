// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/654


/*
:name: random_18_5_1_external_in_package
:description: external constraint blocks of a class declared in a package
:tags: 18.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  class item;
    rand int a, b;
    extern constraint c_a;
    constraint c_b;
  endclass

  constraint item::c_a { a == 4; }
  constraint item::c_b { b == a + 1; }
endpackage

module top;
  p::item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 4)", o.a);
    $display(":assert: (%0d == 5)", o.b);
  end
endmodule
