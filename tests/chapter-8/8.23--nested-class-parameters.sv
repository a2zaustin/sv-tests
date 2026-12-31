// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/222
// Based on https://github.com/aionhw/xezim/issues/2529
// Based on https://github.com/aionhw/xezim/issues/2663


/*
:name: class_nested_class_parameters
:description: each class in a class scope takes its own parameter list
:tags: 8.23
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class outer #(int W = 4);
    class inner #(int V = 2);
      logic [V-1:0] own;
      logic [W-1:0] enclosing;
    endclass
  endclass

  typedef outer #(12)::inner #(20) long_t;
  typedef outer #(6)::inner #() short_t;

  long_t a;
  short_t b;

  initial begin
    a = new;
    b = new;
    a.own = '1;
    a.enclosing = '1;
    b.own = '1;
    b.enclosing = '1;
    $display(":assert: (%0d == 20)", $countones(a.own));
    $display(":assert: (%0d == 12)", $countones(a.enclosing));
    $display(":assert: (%0d == 2)", $countones(b.own));
    $display(":assert: (%0d == 6)", $countones(b.enclosing));
  end
endmodule
