// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1064
// Based on https://github.com/aionhw/xezim/issues/2399
// Based on https://github.com/aionhw/xezim/issues/3100


/*
:name: class_hidden_property_storage
:description: base class code and base handles use the base property that a subclass hides
:tags: 8.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class base;
    int n;
    int q[$];

    function void add(int v);
      n += v;
      q.push_back(v);
    endfunction
  endclass

  typedef base base_t;

  class derived extends base_t;
    int n = 100;
    int q[$];

    function void add_own(int v);
      n += v;
      q.push_back(v);
    endfunction
  endclass

  derived d, other;
  base b;

  initial begin
    d = new;
    other = new;
    d.add(5);
    d.add_own(1);
    d.add_own(2);
    b = d;
    $display(":assert: (%0d == 5)", b.n);
    $display(":assert: (%0d == 103)", d.n);
    $display(":assert: (%0d == 1)", b.q.size());
    $display(":assert: (%0d == 5)", b.q[0]);
    $display(":assert: (%0d == 2)", d.q.size());
    $display(":assert: (%0d == 1)", d.q[0]);
    b = other;
    $display(":assert: (%0d == 0)", b.q.size());
  end
endmodule
