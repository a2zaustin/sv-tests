// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_covergroup_trans.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: transition_bins
:description: transition bins with sequences, value lists and a consecutive repetition
:tags: 19.5.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  covergroup cg with function sample(bit [1:0] v);
    seq: coverpoint v { bins b = (0 => 1 => 2); }
    // 0 => 2, 0 => 3, 1 => 2 and 1 => 3
    arr: coverpoint v { bins b[] = (0, 1 => 2, 3); }
    rep: coverpoint v { bins b = (3 [*2]); }
  endgroup
  cg c = new;

  initial begin
    c.sample(0);
    c.sample(1);
    $display(":assert: (%0d == 0)", int'(c.seq.get_inst_coverage()));
    $display(":assert: (%0d == 0)", int'(c.arr.get_inst_coverage()));
    c.sample(2);
    $display(":assert: (%0d == 100)", int'(c.seq.get_inst_coverage()));
    $display(":assert: (%0d == 25)", int'(c.arr.get_inst_coverage()));
    c.sample(0);
    c.sample(3);
    $display(":assert: (%0d == 50)", int'(c.arr.get_inst_coverage()));
    $display(":assert: (%0d == 0)", int'(c.rep.get_inst_coverage()));
    c.sample(3);
    $display(":assert: (%0d == 100)", int'(c.rep.get_inst_coverage()));
    $finish;
  end
endmodule
