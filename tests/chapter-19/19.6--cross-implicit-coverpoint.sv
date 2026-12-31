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
:name: cross_implicit_coverpoint
:description: the iff guard of a cross does not apply to the implicit coverpoint of a crossed variable
:tags: 19.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [1:0] v, k;
  bit en;
  covergroup cg;
    a: coverpoint v { bins b[] = {0, 1}; }
    x: cross a, k iff (en);  // creates a coverpoint for k with 4 bins
  endgroup
  cg c = new;

  initial begin
    c.sample();
    // a 1/2, k 1/4, x 0/8
    $display(":assert: (%0d == 0)", int'(c.x.get_inst_coverage()));
    $display(":assert: (%0d == 25)", int'(c.get_inst_coverage()));
    en = 1;
    v = 1;
    k = 1;
    c.sample();
    // a 2/2, k 2/4, x 1/8
    $display(":assert: (%0d == 54)", int'(c.get_inst_coverage()));
    $finish;
  end
endmodule
