// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/447


/*
:name: random_18_5_6_bidirectional
:description: a false consequent forces the antecedent of an implication to be false
:tags: 18.5.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int x, y;
  rand bit p, q;
  constraint c {
    x inside {1, 4};
    (x == 1) -> (y == 2);
    y == 3;
    // in parentheses, -> is the logical implication operator
    (p -> q) == 1'b0;
  }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 4)", o.x);
    $display(":assert: (%0d == 1)", o.p);
    $display(":assert: (%0d == 0)", o.q);
  end
endmodule
