// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/754


/*
:name: class_forward_parameterized
:description: a parameterized class is specialized after a forward typedef and before its declaration
:tags: 8.27
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef class c;

  c #(5, byte) a;
  c #(.T(shortint)) b;

  class c #(int P = 2, type T = int);
    T v;

    function int get();
      return P;
    endfunction
  endclass

  initial begin
    a = new;
    b = new;
    a.v = '1;
    b.v = '1;
    $display(":assert: (%0d == 5)", a.get());
    $display(":assert: (%0d == 8)", $countones(a.v));
    $display(":assert: (%0d == 2)", b.get());
    $display(":assert: (%0d == 16)", $countones(b.v));
  end
endmodule
