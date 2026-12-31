// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/583


/*
:name: class_interface_type_conflict_implementation
:description: a class implements an interface class that redeclares a type name inherited twice
:tags: 8.26.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  interface class ic1 #(type T = logic);
    pure virtual function void fn1(T a);
  endclass

  interface class ic2 #(type T = logic);
    pure virtual function void fn2(T a);
  endclass

  interface class ic3 #(type E = logic) extends ic1 #(E), ic2 #(E);
    typedef E T;
  endclass

  class impl implements ic3 #(int);
    int r1, r2;

    virtual function void fn1(int a);
      r1 = a;
    endfunction

    virtual function void fn2(int a);
      r2 = a;
    endfunction
  endclass

  impl o;
  ic3 #(int) h;

  initial begin
    o = new;
    h = o;
    h.fn1(1100);
    h.fn2(2200);
    $display(":assert: (%0d == 1100)", o.r1);
    $display(":assert: (%0d == 2200)", o.r2);
  end
endmodule
