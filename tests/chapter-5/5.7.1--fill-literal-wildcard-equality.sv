// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1399


/*
:name: fill_literal_wildcard_equality
:description: an unbased unsized literal fills the width of the other operand of an equality, but is one bit wide when self-determined
:tags: 5.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [7:0] v;

  initial begin
    v = 8'hff;
    $display(":assert: ('%b' == '1')", v ==? '1);
    $display(":assert: ('%b' == '0')", v !=? '1);
    $display(":assert: ('%b' == '1')", v == '1);
    $display(":assert: ('%b' == '0')", v == $unsigned('1));
  end
endmodule
