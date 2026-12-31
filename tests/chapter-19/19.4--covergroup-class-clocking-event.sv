// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2910


/*
:name: covergroup_class_clocking_event
:description: covergroup in a class sampled on an event of a class property
:tags: 19.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class C;
  int x;
  bit strobe;
  covergroup cg @(strobe);
    coverpoint x { bins b[] = {1, 2}; }
  endgroup
  function new();
    cg = new;
  endfunction
endclass

module top;
  C c;
  initial begin
    c = new;
    #1 c.x = 1;
    #1 c.strobe = 1;
    #1 $display(":assert: (%0d == 50)", int'(c.cg.get_inst_coverage()));
    c.x = 2;
    #1 $display(":assert: (%0d == 50)", int'(c.cg.get_inst_coverage()));
    c.strobe = 0;
    #1 $display(":assert: (%0d == 100)", int'(c.cg.get_inst_coverage()));
    $finish;
  end
endmodule
