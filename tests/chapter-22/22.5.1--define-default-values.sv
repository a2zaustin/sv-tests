// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c22_dir.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: define_default_values
:description: omitted and empty actual arguments take the default values of the formal arguments
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define WEIGHT(a=1, b=2) ((a) * 10 + (b))

module top;
  initial begin
    $display(":assert: (%0d == 12)", `WEIGHT());
    $display(":assert: (%0d == 32)", `WEIGHT(3));
    $display(":assert: (%0d == 14)", `WEIGHT(, 4));
    $display(":assert: (%0d == 56)", `WEIGHT(5, 6));
  end
endmodule
