// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2769


/*
:name: d_conditional_class_handles
:description: the conditional operator selects one of two class handles
:tags: 11.4.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class item;
    int id;

    function new(int id);
      this.id = id;
    endfunction
  endclass

  class table_c;
    item m[int];

    function item find(int k);
      return m.exists(k) ? m[k] : null;
    endfunction

    function item find_or_first(int k);
      item r = m.exists(k) ? m[k] : m[0];
      return r;
    endfunction
  endclass

  table_c t;

  initial begin
    t = new;
    for (int i = 0; i < 6; i++) t.m[i] = new(10 + i);
    $display(":assert: (%0d == 1)", t.find(5) == t.m[5]);
    $display(":assert: (%0d == 15)", t.find(5).id);
    $display(":assert: (%0d == 1)", t.find(8) == null);
    $display(":assert: (%0d == 13)", t.find_or_first(3).id);
    $display(":assert: (%0d == 1)", t.find_or_first(8) == t.m[0]);
  end
endmodule
