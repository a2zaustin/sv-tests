// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/476
// Based on https://github.com/aionhw/xezim-core/issues/70


/*
:name: class_interface_diamond_equal_specializations
:description: a method inherited twice from one specialization of an interface class is a single method
:tags: 8.26.6.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  interface class ibase #(type T = byte);
    pure virtual function T get();
  endclass

  interface class ic1 #(type T = byte) extends ibase #(T);
    pure virtual function T one();
  endclass

  interface class ic2 #(type T = byte) extends ibase #(T);
    pure virtual function T two();
  endclass

  interface class ic3 #(type T = byte) extends ic1 #(T), ic2 #(T);
  endclass

  class impl implements ic3 #(int);
    virtual function int get();
      return 1000;
    endfunction

    virtual function int one();
      return 1001;
    endfunction

    virtual function int two();
      return 1002;
    endfunction
  endclass

  impl o;
  ic1 #(int) h1;
  ic2 #(int) h2;
  ibase #(int) hb;

  initial begin
    o = new;
    h1 = o;
    h2 = o;
    hb = h2;
    $display(":assert: (%0d == 1000)", h1.get());
    $display(":assert: (%0d == 1000)", hb.get());
    $display(":assert: (%0d == 1001)", h1.one());
    $display(":assert: (%0d == 1002)", h2.two());
  end
endmodule
