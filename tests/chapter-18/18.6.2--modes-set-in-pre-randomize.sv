// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/244
// Based on https://github.com/aionhw/xezim/issues/249


/*
:name: random_18_6_2_modes_set_in_pre_randomize
:description: mode changes made in pre_randomize() apply to the same randomize() call
:tags: 18.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int id, x;
  constraint c_id { id != 7; }
  constraint c_one { x == 1; }
  constraint c_two { x == 2; }
  function void pre_randomize();
    id.rand_mode(0);
    c_id.constraint_mode(0);
    c_one.constraint_mode(0);
  endfunction
endclass

module top;
  item o = new;
  int ok;

  initial begin
    o.id = 7;
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 7)", o.id);
    $display(":assert: (%0d == 2)", o.x);
  end
endmodule
