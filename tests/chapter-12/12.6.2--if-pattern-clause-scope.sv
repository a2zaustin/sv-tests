// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2474


/*
:name: if_pattern_clause_scope
:description: a pattern identifier is visible in the later clauses of an if predicate
:tags: 12.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef union tagged {
    void Empty;
    int Data;
  } item_t;

  item_t item;
  int inside_range, outside_range;

  function automatic int pick(item_t i);
    if (i matches tagged Data .n &&& n > 40 &&& n < 50) return n;
    else return -1;
  endfunction

  initial begin
    item = tagged Data 42;
    inside_range = pick(item);
    item = tagged Data 60;
    outside_range = pick(item);
    $display(":assert: (%0d == 42)", inside_range);
    $display(":assert: (%0d == -1)", outside_range);
  end
endmodule
