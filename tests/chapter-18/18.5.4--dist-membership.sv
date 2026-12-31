// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/687


/*
:name: random_18_5_4_dist_membership
:description: a distribution also constrains its expression to the listed values
:tags: 18.5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int x;
  rand int d[3];
  // the first item has the default weight
  constraint c_x { x dist {[5:7], 100 :/ 3}; }
  constraint c_d { foreach (d[i]) d[i] dist {0 := 1, [1:4] :/ 3}; }
endclass

module top;
  item o = new;
  int ok_free, ok_in, x_in, ok_out, bad;

  initial begin
    repeat (10) begin
      ok_free += o.randomize();
      if (!(o.x inside {[5:7], 100})) bad++;
      foreach (o.d[i]) if (!(o.d[i] inside {[0:4]})) bad++;
    end
    ok_in = o.randomize() with { x == 6; };
    x_in = o.x;
    ok_out = o.randomize() with { x == 50; };
    $display(":assert: (%0d == 10)", ok_free);
    $display(":assert: (%0d == 0)", bad);
    $display(":assert: (%0d == 1)", ok_in);
    $display(":assert: (%0d == 6)", x_in);
    $display(":assert: (%0d == 0)", ok_out);
  end
endmodule
