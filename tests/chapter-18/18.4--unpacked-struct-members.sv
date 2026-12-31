// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/862
// Based on https://github.com/aionhw/xezim/issues/1024


/*
:name: random_18_4_unpacked_struct_members
:description: only the rand members of a rand unpacked structure are randomized
:tags: 18.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef enum bit [2:0] {MODE_A = 1, MODE_B = 5} mode_t;

typedef struct {
  rand bit [7:0] off;
  rand mode_t mode;
  bit [7:0] fixed;
} elem_t;

class item;
  rand elem_t e;
  rand elem_t arr[2];
  constraint c {
    e.off == 17;
    e.mode != MODE_A;
    foreach (arr[i]) arr[i].off == i + 3;
  }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    o.e.fixed = 99;
    o.arr[1].fixed = 98;
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 17)", o.e.off);
    $display(":assert: (%0d == 5)", o.e.mode);
    $display(":assert: (%0d == 99)", o.e.fixed);
    $display(":assert: (%0d == 3)", o.arr[0].off);
    $display(":assert: (%0d == 4)", o.arr[1].off);
    $display(":assert: (%0d in (1, 5))", o.arr[1].mode);
    $display(":assert: (%0d == 98)", o.arr[1].fixed);
  end
endmodule
