// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1888


/*
:name: random_18_5_8_2_sum_index_window
:description: array reduction constraint that selects elements by item.index
:tags: 18.5.8.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  int lo = 1, hi = 4;
  rand int a[6];
  constraint c {
    foreach (a[i]) a[i] inside {[1:20]};
    a.sum() with ((item.index >= lo && item.index <= hi) ? item : 0) == 4;
  }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    // four elements of at least 1 add up to 4
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 1)", o.a[1]);
    $display(":assert: (%0d == 1)", o.a[2]);
    $display(":assert: (%0d == 1)", o.a[3]);
    $display(":assert: (%0d == 1)", o.a[4]);
    $display(":assert: (%0d == 1)", o.a[0] inside {[1:20]} && o.a[5] inside {[1:20]});
  end
endmodule
