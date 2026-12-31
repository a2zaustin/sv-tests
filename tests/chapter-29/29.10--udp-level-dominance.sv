// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c29_udp.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: udp_level_dominance
:description: a level-sensitive udp row wins over an edge-sensitive row
:tags: 29.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive p (output reg q, input clk, set);
  table
    ?    1    : ? : 1;
    (01) ?    : ? : 0;
    (?0) ?    : ? : -;
    ?    (?0) : ? : -;
  endtable
endprimitive

module top;
  logic clk, set;
  wire q;

  p u (q, clk, set);

  initial begin
    clk = 0;
    #1 set = 0;
    #1 clk = 1;
    #1 $display(":assert: ('%b' == '0')", q);
    clk = 0;
    #1 set = 1;
    #1 $display(":assert: ('%b' == '1')", q);
    // both the first and the second row match
    clk = 1;
    #1 $display(":assert: ('%b' == '1')", q);
    clk = 0;
    #1 set = 0;
    #1 $display(":assert: ('%b' == '1')", q);
    clk = 1;
    #1 $display(":assert: ('%b' == '0')", q);
  end
endmodule
