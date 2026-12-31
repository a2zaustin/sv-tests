// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c04_regions.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: program_reads_after_nba
:description: a program process woken by a clock edge runs in the reactive region and sees the nonblocking updates of that edge
:tags: 4.4.2.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
program tester (input logic clk, input logic [3:0] q);
  logic [3:0] first, second;

  initial begin
    @(posedge clk);
    first = q;
    @(posedge clk);
    second = q;
    $display(":assert: (%0d == 1)", first);
    $display(":assert: (%0d == 2)", second);
  end
endprogram

module top;
  logic clk = 0;
  logic [3:0] q = 0;

  always @(posedge clk) q <= q + 4'd1;

  tester u (.clk(clk), .q(q));

  initial begin
    #5 clk = 1;
    #5 clk = 0;
    #5 clk = 1;
  end
endmodule
