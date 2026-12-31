// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2839


/*
:name: ignored_bins_coverage
:description: bins without values and coverpoints without bins do not contribute to the coverage
:tags: 19.11.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [2:0] v;
  covergroup cg_auto;
    option.auto_bin_max = 4;
    // the automatic bins 0-1, 2-3, 4-5 and 6-7 become 2-3, 4 and 7
    coverpoint v { ignore_bins ig = {[0:1], [5:6]}; }
  endgroup
  covergroup cg_empty;
    full: coverpoint v { bins two = {2}; }
    empty: coverpoint v {
      option.weight = 5;
      bins b = {0};
      ignore_bins ig = {0};
    }
  endgroup
  cg_auto c_auto = new;
  cg_empty c_empty = new;

  initial begin
    v = 2;
    c_auto.sample();
    c_empty.sample();
    $display(":assert: (%0d == 33)", int'(c_auto.get_inst_coverage()));
    $display(":assert: (%0d == 100)", int'(c_empty.get_inst_coverage()));
    v = 4;
    c_auto.sample();
    $display(":assert: (%0d == 67)", int'(c_auto.get_inst_coverage()));
    v = 7;
    c_auto.sample();
    $display(":assert: (%0d == 100)", int'(c_auto.get_inst_coverage()));
    $finish;
  end
endmodule
