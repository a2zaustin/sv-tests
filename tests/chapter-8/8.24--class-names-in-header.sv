// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2038
// Based on https://github.com/aionhw/xezim/issues/3200


/*
:name: class_names_in_out_of_block_header
:description: the arguments of an out-of-block declaration are resolved in the scope of the class
:tags: 8.24
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  localparam int W = 4;

  class c #(type T = int);
    localparam int W = 12;
    typedef logic [W-1:0] word_t;

    extern function word_t pick(T sel, input logic [W-1:0] a, word_t b);
  endclass

  function c::word_t c::pick(T sel, input logic [W-1:0] a, word_t b);
    return (sel == "a") ? a : b;
  endfunction

  c #(string) h;

  initial begin
    h = new;
    $display(":assert: ('%h' == 'abc')", h.pick("a", 12'habc, 12'hdef));
    $display(":assert: ('%h' == 'def')", h.pick("b", 12'habc, 12'hdef));
  end
endmodule
