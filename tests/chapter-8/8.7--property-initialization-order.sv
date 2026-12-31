// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1711
// Based on https://github.com/aionhw/xezim/issues/496


/*
:name: class_property_initialization_order
:description: derived property initializers run after super.new and before the rest of the constructor
:tags: 8.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class base;
    int b = 1;

    function new(int v);
      b = b + v;
    endfunction
  endclass

  class derived extends base;
    int d = b * 2;
    int e;

    function new();
      super.new(9);
      e = d + 1;
    endfunction
  endclass

  derived h;

  initial begin
    h = new;
    $display(":assert: (%0d == 10)", h.b);
    $display(":assert: (%0d == 20)", h.d);
    $display(":assert: (%0d == 21)", h.e);
  end
endmodule
