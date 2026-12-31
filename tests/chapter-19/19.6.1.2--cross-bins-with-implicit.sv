// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3204


/*
:name: cross_bins_with_implicit
:description: a with clause selects bins of a cross of variables
:tags: 19.6.1.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [1:0] a, b;
  covergroup cg;
    x: cross a, b { bins same = x with (a == b); }  // and 12 automatic bins
  endgroup
  cg c = new;

  initial begin
    a = 2;
    b = 2;
    c.sample();
    $display(":assert: (%0d == 8)", int'(c.x.get_inst_coverage()));   // 1/13
    a = 1;
    b = 1;
    c.sample();
    $display(":assert: (%0d == 8)", int'(c.x.get_inst_coverage()));
    a = 0;
    c.sample();
    $display(":assert: (%0d == 15)", int'(c.x.get_inst_coverage()));  // 2/13
    $finish;
  end
endmodule
