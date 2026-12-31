// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1422


/*
:name: enum_methods_no_parentheses
:description: enum methods without parentheses on properties, elements and members
:tags: 6.19.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum {E4 = 4, E6 = 6, E9 = 9} level_e;
  typedef struct { level_e f; int k; } rec_t;
  class holder;
    level_e p = E6;
    function string text ();
      return p.name;
    endfunction
  endclass

  rec_t s = '{f: E9, k: 0};
  level_e a [2] = '{E4, E6};
  holder h = new;

  initial begin
    $display(":assert: ('%s' == 'E9')", s.f.name);
    $display(":assert: ('%s' == 'E6')", a[1].name);
    $display(":assert: ('%s' == 'E6')", h.p.name);
    $display(":assert: ('%s' == 'E6')", h.text());
    $display(":assert: (%0d == 4)", h.p.first);
    $display(":assert: (%0d == 9)", h.p.last);
    $display(":assert: (%0d == 9)", a[1].next);
    $display(":assert: (%0d == 6)", s.f.prev);
    $display(":assert: (%0d == 3)", s.f.num);
  end
endmodule
