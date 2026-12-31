// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1711


/*
:name: class_shallow_copy_random_state
:description: a shallow copy keeps the rand_mode and constraint_mode state of the source
:tags: 8.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class c;
    rand int x;
    rand int y;
    constraint limit { y < 10; }
  endclass

  c a, b;

  initial begin
    a = new;
    a.x.rand_mode(0);
    a.limit.constraint_mode(0);
    b = new a;
    $display(":assert: (%0d == 0)", b.x.rand_mode());
    $display(":assert: (%0d == 1)", b.y.rand_mode());
    $display(":assert: (%0d == 0)", b.limit.constraint_mode());
  end
endmodule
