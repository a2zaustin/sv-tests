// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1603


/*
:name: cross_implicit_coverpoint_member
:description: the implicit coverpoint of a crossed variable is a member with the name of the variable
:tags: 19.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [1:0] v, k;
  covergroup cg;
    option.per_instance = 1;
    a: coverpoint v;
    x: cross a, k;  // creates a coverpoint k with 4 bins
  endgroup
  cg c = new;

  initial begin
    c.sample();
    $display(":assert: (%0d == 25)", int'(c.k.get_inst_coverage()));
    k = 1;
    c.sample();
    // a 1/4, k 2/4
    $display(":assert: (%0d == 25)", int'(c.a.get_inst_coverage()));
    $display(":assert: (%0d == 50)", int'(c.k.get_inst_coverage()));
    $finish;
  end
endmodule
