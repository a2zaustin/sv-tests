// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1166


/*
:name: random_18_5_10_solve_order_solutions
:description: variable ordering does not remove solutions
:tags: 18.5.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [1:0] a, b;
  rand bit [3:0] c;
  constraint k { c == a * b; c == 9; }
  constraint order { solve a, b before c; }
endclass

module top;
  item o = new;
  int ok, bad;

  initial begin
    repeat (10) begin
      ok += o.randomize();
      if (o.a != 3 || o.b != 3) bad++;
    end
    $display(":assert: (%0d == 10)", ok);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
