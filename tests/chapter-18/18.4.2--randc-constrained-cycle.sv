// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3220


/*
:name: random_18_4_2_randc_constrained_cycle
:description: a constrained randc variable takes every legal value once before it repeats one
:tags: 18.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  randc bit [2:0] v;
  constraint c { v != 3; }
endclass

module top;
  item o = new;
  int ok, full;
  bit [7:0] seen;

  initial begin
    repeat (2) begin
      seen = 0;
      repeat (7) begin
        ok += o.randomize();
        seen[o.v] = 1;
      end
      if (seen == 8'b1111_0111) full++;
    end
    $display(":assert: (%0d == 14)", ok);
    $display(":assert: (%0d == 2)", full);
  end
endmodule
