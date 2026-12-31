// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c04_sched.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: nba_source_order
:description: nonblocking updates of one process take effect in the order the statements were executed
:tags: 4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic c;
  logic [3:0] d1, d2;

  initial begin
    c <= 0;
    c <= 1;
    d1 <= 4'h0;
    d1[0] <= 1'b1;
    d2[0] <= 1'b1;
    d2 <= 4'h8;
    #1;
    $display(":assert: ('%b' == '1')", c);
    $display(":assert: ('%h' == '1')", d1);
    $display(":assert: ('%h' == '8')", d2);
  end
endmodule
