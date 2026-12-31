// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/848


/*
:name: random_18_4_associative_array
:description: randomizing an associative array keeps its keys and randomizes its elements
:tags: 18.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [7:0] m[string];
  constraint c {
    foreach (m[k]) m[k] inside {[10:20]};
    m.sum() with (int'(item)) == 50;
  }
endclass

module top;
  item o = new;
  int ok, total, bad;

  initial begin
    o.m["a"] = 0;
    o.m["b"] = 0;
    o.m["c"] = 0;
    ok = o.randomize();
    foreach (o.m[k]) begin
      total += o.m[k];
      if (o.m[k] < 10 || o.m[k] > 20) bad++;
    end
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 3)", o.m.num());
    $display(":assert: (%0d == 1)", o.m.exists("a") && o.m.exists("b") && o.m.exists("c"));
    $display(":assert: (%0d == 50)", total);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
