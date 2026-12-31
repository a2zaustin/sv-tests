// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c05_lex.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: integers_signed_values
:description: the s designator makes a based literal signed, and a negated literal keeps its signedness
:tags: 5.7.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int i;

  initial begin
    i = 4'shf;
    $display(":assert: (%0d == -1)", i);
    i = 4'hf;
    $display(":assert: (%0d == 15)", i);
    i = -4'sd15;
    $display(":assert: (%0d == 1)", i);
    i = 8'sd200;
    $display(":assert: (%0d == -56)", i);
    i = -12 / 3;
    $display(":assert: (%0d == -4)", i);
    i = -'d12 / 3;
    $display(":assert: (%0d == 1431655761)", i);
  end
endmodule
