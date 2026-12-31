// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1357


/*
:name: class_unadorned_parameterized_name
:description: the unadorned name of a parameterized class in its own body is the default specialization
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class c #(int P = 1);
    function int get();
      return P;
    endfunction

    function c make();
      c r = new;
      return r;
    endfunction
  endclass

  c #(5) a;
  c #(1) d;

  initial begin
    a = new;
    d = a.make();
    $display(":assert: (%0d == 5)", a.get());
    $display(":assert: (%0d == 1)", d.get());
  end
endmodule
