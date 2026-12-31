// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/851


/*
:name: coverpoint_data_type
:description: the coverpoint expression is converted to the explicit type of the coverpoint
:tags: 19.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int x;
  covergroup cg;
    bit [2:0] cp: coverpoint x { bins three = {3}; bins four = {4}; }
  endgroup
  cg c = new;

  initial begin
    x = 11;  // 3'(11) is 3
    c.sample();
    $display(":assert: (%0d == 50)", int'(c.get_inst_coverage()));
    x = 20;  // 3'(20) is 4
    c.sample();
    $display(":assert: (%0d == 100)", int'(c.get_inst_coverage()));
    $finish;
  end
endmodule
