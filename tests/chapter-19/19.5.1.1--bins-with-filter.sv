// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1135


/*
:name: bins_with_filter
:description: a with clause filters the values before they are distributed to the bins
:tags: 19.5.1.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [3:0] v;
  covergroup cg;
    // 0-2, 3-5, {7, 8, 10} and 11-15
    fixed: coverpoint v { bins b[4] = {[0:15]} with (!(item inside {6, 9})); }
    // 0, 2, ..., 14
    even: coverpoint v { bins b[] = even with (item % 2 == 0); }
  endgroup
  cg c = new;

  task check(bit [3:0] val);
    v = val;
    c.sample();
  endtask

  initial begin
    check(0);
    check(2);
    $display(":assert: (%0d == 25)", int'(c.fixed.get_inst_coverage()));
    check(3);
    check(6);
    $display(":assert: (%0d == 50)", int'(c.fixed.get_inst_coverage()));
    check(7);
    check(10);
    $display(":assert: (%0d == 75)", int'(c.fixed.get_inst_coverage()));
    check(11);
    $display(":assert: (%0d == 100)", int'(c.fixed.get_inst_coverage()));
    // 0, 2, 6 and 10
    $display(":assert: (%0d == 50)", int'(c.even.get_inst_coverage()));
    $finish;
  end
endmodule
