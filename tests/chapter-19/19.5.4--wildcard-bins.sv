// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_covergroup_wildcard_bins.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: wildcard_bins
:description: single wildcard bin and an array of wildcard bins
:tags: 19.5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [3:0] v;
  covergroup cg;
    one: coverpoint v { wildcard bins b = {4'b11??}; }
    // 8, 9, 12 and 13
    arr: coverpoint v { wildcard bins b[] = {4'b1?0?}; }
  endgroup
  cg c = new;

  initial begin
    v = 8;
    c.sample();
    v = 10;
    c.sample();
    $display(":assert: (%0d == 0)", int'(c.one.get_inst_coverage()));
    $display(":assert: (%0d == 25)", int'(c.arr.get_inst_coverage()));
    v = 13;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.one.get_inst_coverage()));
    $display(":assert: (%0d == 50)", int'(c.arr.get_inst_coverage()));
    $finish;
  end
endmodule
