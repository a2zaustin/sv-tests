// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1713


/*
:name: class_prototype_default_argument
:description: a default argument of the prototype applies when the out-of-block declaration omits it
:tags: 8.24
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class c;
    int x;

    extern function new(int x = 4);
    extern function int f(int a = 10, int b = 20);
  endclass

  function c::new(int x);
    this.x = x;
  endfunction

  function int c::f(int a, int b = 20);
    return a * 100 + b;
  endfunction

  c h;

  initial begin
    h = new;
    $display(":assert: (%0d == 4)", h.x);
    $display(":assert: (%0d == 1020)", h.f());
    $display(":assert: (%0d == 120)", h.f(1));
    $display(":assert: (%0d == 102)", h.f(1, 2));
  end
endmodule
