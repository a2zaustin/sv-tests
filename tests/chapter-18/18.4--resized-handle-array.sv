// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/254
// Based on https://github.com/aionhw/xezim/issues/1259


/*
:name: random_18_4_resized_handle_array
:description: growing a dynamic array of handles keeps the objects and adds null elements
:tags: 18.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [3:0] v;
  constraint c { v == 9; }
endclass

class box;
  rand item d[];
  constraint c { d.size() == 3; }
endclass

module top;
  box o = new;
  item first, second;
  int ok;

  initial begin
    first = new;
    second = new;
    o.d = new[2];
    o.d[0] = first;
    o.d[1] = second;
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 3)", o.d.size());
    $display(":assert: (%0d == 1)", o.d[0] == first);
    $display(":assert: (%0d == 1)", o.d[1] == second);
    $display(":assert: (%0d == 1)", o.d[2] == null);
    $display(":assert: (%0d == 9)", first.v);
    $display(":assert: (%0d == 9)", second.v);
  end
endmodule
