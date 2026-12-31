// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/61


/*
:name: function_implicit_return_type
:description: a function without a return type returns a 1-bit logic value
:tags: 13.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class C;
    extern function odd(int v);
  endclass

  // an out-of-class definition can leave out the type as well
  function C::odd(int v);
    odd = v[0];
  endfunction

  function automatic low(input logic [3:0] v);
    low = v;
  endfunction

  C c = new;

  initial begin
    $display(":assert: (%0d == 1)", c.odd(3));
    $display(":assert: (%0d == 0)", c.odd(4));
    $display(":assert: (%0d == 0)", low(4'b0110));
    $display(":assert: (%0d == 1)", $bits(low(4'b0110)));
  end
endmodule
