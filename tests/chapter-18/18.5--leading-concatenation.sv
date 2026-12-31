// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/446


/*
:name: random_18_5_leading_concatenation
:description: a constraint expression may start with a concatenation
:tags: 18.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [3:0] a, b;
  constraint c { {a, b} inside {8'h5c}; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 5)", o.a);
    $display(":assert: (%0d == 12)", o.b);
  end
endmodule
