// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/9
// Based on https://github.com/aionhw/xezim/issues/28
// Based on https://github.com/aionhw/xezim/issues/296


/*
:name: random_18_12_structs_and_arrays
:description: std::randomize() of a packed structure and of a local dynamic array of them
:tags: 18.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef struct packed {
  bit [7:0] a;
  bit [7:0] b;
} pair_t;

module top;
  pair_t p;
  int ok, bad;

  function automatic int count_bad();
    pair_t d[];
    int n = 0;
    if (!std::randomize(d) with { d.size() == 3; foreach (d[i]) { d[i].a == i; d[i].b == 1; } }) n++;
    if (d.size() != 3) n++;
    foreach (d[i]) if (d[i].a != i || d[i].b != 1) n++;
    return n;
  endfunction

  initial begin
    ok = std::randomize(p) with { p.a == 8'h12; p.b == p.a + 1; };
    bad = count_bad();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: ('%h' == '1213')", p);
    $display(":assert: (%0d == 0)", bad);
  end
endmodule
