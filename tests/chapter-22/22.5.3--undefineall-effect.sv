// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c22_dir.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: undefineall_effect
:description: undefineall removes every macro defined before it and later definitions work again
:tags: 22.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define A 1
`define B(x) x
`undefineall
`define C 3

module top;
  int n;

  initial begin
    n = 0;
`ifdef A
    n = n + 1;
`endif
`ifdef B
    n = n + 10;
`endif
`ifdef C
    n = n + 100;
`endif
    $display(":assert: (%0d == 100)", n);
  end
endmodule
