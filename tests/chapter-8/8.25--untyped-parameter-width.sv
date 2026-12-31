// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3136


/*
:name: class_untyped_parameter_width
:description: a class parameter without a type takes the width of the value given to it
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class box #(parameter P = 3'd5);
    bit [$bits(P)-1:0] v;
  endclass

  box #(3'd5) a;
  box #(8'd5) b;

  initial begin
    a = new;
    b = new;
    a.v = '1;
    b.v = '1;
    $display(":assert: (%0d == 3)", $countones(a.v));
    $display(":assert: (%0d == 8)", $countones(b.v));
  end
endmodule
