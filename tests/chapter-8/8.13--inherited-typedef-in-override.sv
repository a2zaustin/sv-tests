// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1579


/*
:name: class_inherited_typedef_in_override
:description: an override whose argument and result use a type and constant of the base class
:tags: 8.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class base;
    localparam int WIDTH = 40;
    typedef logic [WIDTH-1:0] word_t;

    virtual function word_t run(word_t a);
      return a;
    endfunction
  endclass

  class derived #(type T = byte) extends base;
    virtual function word_t run(word_t a);
      return a + $bits(a);
    endfunction
  endclass

  derived #() d;
  base b;
  logic [63:0] r;

  initial begin
    d = new;
    b = d;
    r = b.run(40'h12_3456_7800);
    // 40 is 28 in hexadecimal
    $display(":assert: ('%h' == '0000001234567828')", r);
  end
endmodule
