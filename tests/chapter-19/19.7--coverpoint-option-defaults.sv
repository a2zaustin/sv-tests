// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2013
// Based on https://github.com/aionhw/xezim/issues/1925
// Based on https://github.com/aionhw/xezim/issues/1625


/*
:name: coverpoint_option_defaults
:description: options that a coverpoint takes from its covergroup and options that it does not
:tags: 19.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class C;
  int v;
  covergroup cg;
    option.weight = 9;
    option.goal = 70;
    option.comment = "group";
    option.at_least = 4;
    c1: coverpoint v;
    c2: coverpoint v { option.weight = 3; option.at_least = 2; }
  endgroup
  function new();
    cg = new;
  endfunction
endclass

module top;
  C c;
  initial begin
    c = new;
    $display(":assert: (%0d == 9)", c.cg.option.weight);
    $display(":assert: (%0d == 70)", c.cg.option.goal);
    $display(":assert: ('%s' == 'group')", c.cg.option.comment);
    // weight, goal and comment are not defaults for the coverpoints
    $display(":assert: (%0d == 1)", c.cg.c1.option.weight);
    $display(":assert: (%0d == 100)", c.cg.c1.option.goal);
    $display(":assert: (%0d == 0)", c.cg.c1.option.comment.len());
    $display(":assert: (%0d == 4)", c.cg.c1.option.at_least);
    $display(":assert: (%0d == 3)", c.cg.c2.option.weight);
    $display(":assert: (%0d == 2)", c.cg.c2.option.at_least);
    $finish;
  end
endmodule
