// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1030
// Based on https://github.com/aionhw/xezim/issues/1184


/*
:name: random_18_5_9_back_reference
:description: a contained object constrains random variables of its parent through a back reference
:tags: 18.5.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef class child;

class parent;
  rand child c;
  rand bit [7:0] x;
  constraint k { x inside {[1:200]}; }
  function new();
    c = new(this);
  endfunction
endclass

class child;
  parent p;
  rand bit [7:0] y;
  constraint k { y == p.x + 1; }
  function new(parent p);
    this.p = p;
  endfunction
endclass

module top;
  parent o = new;
  int ok, bad;

  initial begin
    repeat (5) begin
      ok += o.randomize();
      if (!(o.x inside {[1:200]}) || o.c.y != o.x + 1) bad++;
    end
    $display(":assert: (%0d == 5)", ok);
    $display(":assert: (%0d == 0)", bad);
    ok = o.randomize() with { c.y == 50; };
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 49)", o.x);
  end
endmodule
