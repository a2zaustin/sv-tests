// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1873


/*
:name: proc_assign_priority
:description: procedural continuous assignment overrides procedural assignments until deassign
:tags: 10.6.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] q, a;

  initial begin
    q = 4'h1;
    a = 4'h3;
    assign q = a;
    #1 $display(":assert: ('%h' == '3')", q);
    // ordinary assignments have no effect
    q = 4'h9;
    #1 $display(":assert: ('%h' == '3')", q);
    // the right-hand side is tracked
    a = 4'h6;
    #1 $display(":assert: ('%h' == '6')", q);
    // a second assign replaces the first
    assign q = 4'hc;
    a = 4'h1;
    #1 $display(":assert: ('%h' == 'c')", q);
    // the value is held after deassign
    deassign q;
    #1 $display(":assert: ('%h' == 'c')", q);
    q = 4'h2;
    #1 $display(":assert: ('%h' == '2')", q);
  end
endmodule
