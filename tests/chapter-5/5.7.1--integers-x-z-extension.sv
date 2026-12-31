// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c05_lex.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: integers_x_z_extension
:description: a leftmost x or z digit extends to the size of the literal, and an unsized literal extends to the size of the expression
:tags: 5.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [15:0] v;
  logic [67:0] w;

  initial begin
    v = 'bz1;
    $display(":assert: ('%b' == 'zzzzzzzzzzzzzzz1')", v);
    v = 4'bx1;
    $display(":assert: ('%b' == '000000000000xxx1')", v);
    v = 12'hz_a;
    $display(":assert: ('%b' == '0000zzzzzzzz1010')", v);
    w = 'hx;
    $display(":assert: (%0d == 1)", w === {68{1'bx}});
    w = 'h3x;
    $display(":assert: (%0d == 1)", w === {62'b0, 2'b11, 4'bxxxx});
  end
endmodule
