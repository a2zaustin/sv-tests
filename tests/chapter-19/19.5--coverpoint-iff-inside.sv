// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/605
// Based on https://github.com/aionhw/xezim/issues/611


/*
:name: coverpoint_iff_inside
:description: iff guards with an inside operator on a bin and on a coverpoint
:tags: 19.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int v, m;
  covergroup cg;
    cp_bin: coverpoint v { bins one = {1} iff (m inside {2, 3}); }
    cp_all: coverpoint v iff (m inside {[3:4]}) { bins one = {1}; }
  endgroup
  cg c = new;

  initial begin
    v = 1;
    m = 1;
    c.sample();
    $display(":assert: (%0d == 0)", int'(c.cp_bin.get_inst_coverage()));
    $display(":assert: (%0d == 0)", int'(c.cp_all.get_inst_coverage()));
    m = 2;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.cp_bin.get_inst_coverage()));
    $display(":assert: (%0d == 0)", int'(c.cp_all.get_inst_coverage()));
    m = 4;
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.cp_all.get_inst_coverage()));
    $finish;
  end
endmodule
