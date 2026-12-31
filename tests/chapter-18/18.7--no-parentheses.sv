// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/449
// Based on https://github.com/aionhw/xezim/issues/692


/*
:name: random_18_7_no_parentheses
:description: in-line constraints on a randomize call without parentheses
:tags: 18.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int x;
  constraint c { x inside {[0:1000]}; }
  function int own();
    return randomize with { x == 7; };
  endfunction
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize with { x == 19; };
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 19)", o.x);
    ok = o.own();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 7)", o.x);
    ok = o.randomize with { x == 2000; };
    $display(":assert: (%0d == 0)", ok);
  end
endmodule
