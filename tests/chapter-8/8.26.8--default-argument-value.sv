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
:name: class_interface_default_argument
:description: a default argument value of an interface class method is used in a call through its handle
:tags: 8.26.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  interface class ifc;
    localparam int K = 10;
    pure virtual function int f(int x = K);
  endclass

  class impl implements ifc;
    virtual function int f(int x = ifc::K);
      return x + 1;
    endfunction
  endclass

  impl o;
  ifc h;

  initial begin
    o = new;
    h = o;
    $display(":assert: (%0d == 11)", h.f());
    $display(":assert: (%0d == 6)", h.f(5));
  end
endmodule
