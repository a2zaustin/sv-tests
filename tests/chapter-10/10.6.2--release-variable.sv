// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2124


/*
:name: release_variable
:description: value of a variable after release, with procedural and continuous drivers
:tags: 10.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] a = 4'h5;
  logic [3:0] p, c;
  always_comb p = a;
  assign c = a;

  initial begin
    #1;
    force p = 4'h9;
    force c = 4'h9;
    #1 $display(":assert: ('%h %h' == '9 9')", p, c);
    release p;
    release c;
    // p holds its value until the next procedural assignment
    #1 $display(":assert: ('%h %h' == '9 5')", p, c);
    a = 4'h6;
    #1 $display(":assert: ('%h %h' == '6 6')", p, c);
  end
endmodule
