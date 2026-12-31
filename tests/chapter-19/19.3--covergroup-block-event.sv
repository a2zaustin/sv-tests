// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/853


/*
:name: covergroup_block_event
:description: covergroup sampled when a task begins or ends
:tags: 19.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int x = 1;
  task t1();
    #1 x = 2;
    #1;
  endtask

  covergroup cg_begin @@(begin t1);
    coverpoint x { bins one = {1}; }
  endgroup
  covergroup cg_end @@(end t1);
    coverpoint x { bins two = {2}; }
  endgroup
  cg_begin c_begin = new;
  cg_end c_end = new;

  initial begin
    #1;
    $display(":assert: (%0d == 0)", int'(c_begin.get_inst_coverage()));
    t1();
    #1;
    $display(":assert: (%0d == 100)", int'(c_begin.get_inst_coverage()));
    $display(":assert: (%0d == 100)", int'(c_end.get_inst_coverage()));
    $finish;
  end
endmodule
