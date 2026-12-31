// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/918
// Based on https://github.com/aionhw/xezim/issues/1887


/*
:name: random_18_5_5_unique_arrays
:description: unique over a scalar, a fixed-size array and a dynamic array
:tags: 18.5.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand bit [2:0] n;
  rand bit [2:0] a[3];
  rand bit [2:0] b[];
  constraint c { b.size() == 4; unique {n, a, b}; }
endclass

class too_many;
  rand bit [1:0] a[5];
  constraint c { unique {a}; }
endclass

module top;
  item o = new;
  too_many t = new;
  int ok, ok_many;
  bit [7:0] seen;

  initial begin
    ok = o.randomize();
    seen[o.n] = 1;
    foreach (o.a[i]) seen[o.a[i]] = 1;
    foreach (o.b[i]) seen[o.b[i]] = 1;
    ok_many = t.randomize();
    // eight distinct 3-bit values
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 4)", o.b.size());
    $display(":assert: (%0d == 255)", seen);
    // five elements cannot differ in 2 bits
    $display(":assert: (%0d == 0)", ok_many);
  end
endmodule
