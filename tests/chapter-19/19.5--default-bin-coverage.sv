// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_covergroup_default_bins.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: default_bin_coverage
:description: the default bin does not contribute to the coverage of a coverpoint
:tags: 19.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [3:0] v;
  covergroup cg;
    coverpoint v {
      bins low = {[0:3]};
      bins high = {[12:15]};
      bins other = default;
    }
  endgroup
  cg c = new;

  initial begin
    v = 7;
    c.sample();
    $display(":assert: (%0d == 0)", int'(c.get_inst_coverage()));
    v = 1;
    c.sample();
    $display(":assert: (%0d == 50)", int'(c.get_inst_coverage()));
    v = 12;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.get_inst_coverage()));
    $finish;
  end
endmodule
