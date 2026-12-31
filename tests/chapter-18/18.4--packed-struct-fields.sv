// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/246


/*
:name: random_18_4_packed_struct_fields
:description: constraints on fields and part-selects of a rand packed structure
:tags: 18.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef struct packed {
  bit [3:0] x;
  bit [3:0] y;
} low_t;

typedef struct packed {
  logic [7:0] hi;
  low_t lo;
} word_t;

class item;
  rand word_t w;
  constraint c {
    w.hi == 8'h5a;
    w.lo.x inside {4'hc};
    w.lo.y[3:2] == 0;
    w.lo.y[1:0] == 2'b11;
  }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: ('%h' == '5ac3')", o.w);
  end
endmodule
