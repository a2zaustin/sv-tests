// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/297


/*
:name: random_18_5_3_inside_array
:description: an array in a set stands for all of its elements
:tags: 18.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  int fixed[3] = '{2, 4, 6};
  int queue[$] = '{6, 8};
  rand int x;
  constraint c { x inside {fixed}; x inside {queue}; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    // 6 is the only common element
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 6)", o.x);
    o.queue = '{};
    ok = o.randomize();
    $display(":assert: (%0d == 0)", ok);
  end
endmodule
