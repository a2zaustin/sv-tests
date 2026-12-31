// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2538


/*
:name: random_18_14_2_child_thread_seeding
:description: a new thread is seeded from the generator of its parent
:tags: 18.14.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  process p;
  int unsigned a, b, c, d;

  initial begin
    p = process::self();
    p.srandom(33);
    fork
      a = $urandom;
    join
    b = $urandom;
    p.srandom(33);
    fork
      begin
        c = $urandom;
        // extra draws of the child do not affect the parent
        repeat (3) void'($urandom);
      end
    join
    d = $urandom;
    $display(":assert: (%0d == %0d)", a, c);
    $display(":assert: (%0d == %0d)", b, d);
  end
endmodule
