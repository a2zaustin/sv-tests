// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/214


/*
:name: random_18_5_9_object_array
:description: constraints on the members of the objects in a rand array of handles
:tags: 18.5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class child;
  rand int x, y;
endclass

class parent;
  rand child c[2];
  rand int n;
  constraint k {
    c[0].x == 6;
    foreach (c[i]) c[i].y == i + 1;
    n == c[0].x + c[1].y;
  }
  function new();
    foreach (c[i]) c[i] = new;
  endfunction
endclass

module top;
  parent o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 6)", o.c[0].x);
    $display(":assert: (%0d == 1)", o.c[0].y);
    $display(":assert: (%0d == 2)", o.c[1].y);
    $display(":assert: (%0d == 8)", o.n);
  end
endmodule
