// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/336


/*
:name: random_18_5_3_range_bounds
:description: state variables, casts, $ and reversed bounds in the ranges of a set
:tags: 18.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  int lo = 9, hi = 3;
  rand int x;
  rand bit [7:0] y, z;
  // a range whose low bound is above its high bound is empty
  constraint c_x { x inside {[lo:hi], 42}; }
  constraint c_y { y inside {[8'd7:8'(7)]}; }
  constraint c_z { !(z inside {[$:4], [6:$]}); }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 42)", o.x);
    $display(":assert: (%0d == 7)", o.y);
    $display(":assert: (%0d == 5)", o.z);
  end
endmodule
