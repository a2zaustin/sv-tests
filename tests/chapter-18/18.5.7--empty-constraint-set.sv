// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_constraint_empty_set.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: random_18_5_7_empty_constraint_set
:description: empty constraint sets add no constraint
:tags: 18.5.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  int m;
  rand bit [3:0] x;
  rand bit [3:0] a[2];
  constraint c {
    if (m == 6) { } else { x == 7; }
    (m == 6) -> { }
    (m == 6) -> x != 7;
    foreach (a[i]) { }
  }
endclass

module top;
  item o = new;
  int ok, ok_empty, bad;

  initial begin
    o.m = 2;
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 7)", o.x);
    o.m = 6;
    repeat (10) begin
      ok_empty += o.randomize();
      if (o.x == 7) bad++;
    end
    $display(":assert: (%0d == 10)", ok_empty);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
