// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/24.7_program_implicit_finish.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim
//
// SPDX-License-Identifier: Apache-2.0


/*
:name: program_implicit_finish
:description: simulation ends when the initial procedures of all programs have completed
:tags: 24.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
program p1(input logic clk);
  initial repeat (2) @(posedge clk);
endprogram

program p2(input logic clk);
  initial repeat (4) @(posedge clk);
endprogram

module top;
  logic clk = 0;
  always #5 clk = ~clk;

  p1 a(clk);
  p2 b(clk);

  initial #1000 $finish;

  final $display(":assert: (%0d == 35)", $time);
endmodule
