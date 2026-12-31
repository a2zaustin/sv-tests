// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2538
// Based on https://github.com/aionhw/xezim/issues/3193


/*
:name: random_18_14_3_object_seeded_at_creation
:description: a new object is seeded from the generator of the thread that creates it
:tags: 18.14.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int v;
endclass

module top;
  item a, b;
  process p;
  int ok;

  initial begin
    p = process::self();
    p.srandom(12);
    a = new;
    p.srandom(12);
    b = new;
    ok += a.randomize();
    ok += b.randomize();
    $display(":assert: (%0d == 2)", ok);
    $display(":assert: (%0d == %0d)", a.v, b.v);
  end
endmodule
