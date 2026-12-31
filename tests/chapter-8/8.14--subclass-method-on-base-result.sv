// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/683


/*
:name: class_subclass_method_on_base_result
:description: a subclass method called on the base class result of an inherited method
:should_fail_because: the declared result type is the base class, which has no such method
:tags: 8.14
:unsynthesizable: 1
*/
module top;
  class base;
    int a;

    function base set_a(int v);
      a = v;
      return this;
    endfunction
  endclass

  class derived extends base;
    int b;

    function void set_b(int v);
      b = v;
    endfunction
  endclass

  derived d;

  initial begin
    d = new;
    d.set_a(1).set_b(2);
  end
endmodule
