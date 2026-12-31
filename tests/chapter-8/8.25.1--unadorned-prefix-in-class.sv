// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1357
// Based on https://github.com/aionhw/xezim/issues/1713


/*
:name: class_unadorned_prefix_in_class
:description: an unadorned class scope prefix within the class names the current specialization
:tags: 8.25.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class c #(int P = 1, type T = int);
    static T last;

    extern static function T f();
  endclass

  function c::T c::f();
    c::last = P + c::P;
    return c::last;
  endfunction

  int r1, r5;

  initial begin
    r1 = c #()::f();
    r5 = c #(5)::f();
    $display(":assert: (%0d == 2)", r1);
    $display(":assert: (%0d == 10)", r5);
    $display(":assert: (%0d == 2)", c #(1)::last);
    $display(":assert: (%0d == 10)", c #(5)::last);
  end
endmodule
