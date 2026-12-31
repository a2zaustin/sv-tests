// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1711
// Based on https://github.com/aionhw/xezim-core/issues/558


/*
:name: class_shallow_copy_contents
:description: a shallow copy runs no constructor or initializer, copies arrays and shares nested objects
:tags: 8.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class inner;
    int v = 1;
  endclass

  class outer;
    static int made;
    int a = 5;
    int q[$];
    int f[2];
    inner i;

    function new();
      made++;
      i = new;
    endfunction
  endclass

  initial begin
    automatic outer p = new;
    automatic outer c;
    p.a = 6;
    p.q.push_back(10);
    p.f[1] = 20;
    c = new p;
    // the copy keeps the old values of everything but the shared object
    p.a = 7;
    p.q.push_back(11);
    p.f[1] = 21;
    p.i.v = 2;
    $display(":assert: (%0d == 1)", outer::made);
    $display(":assert: (%0d == 1)", c != p);
    $display(":assert: (%0d == 6)", c.a);
    $display(":assert: (%0d == 1)", c.q.size());
    $display(":assert: (%0d == 10)", c.q[0]);
    $display(":assert: (%0d == 20)", c.f[1]);
    $display(":assert: (%0d == 1)", c.i == p.i);
    $display(":assert: (%0d == 2)", c.i.v);
  end
endmodule
