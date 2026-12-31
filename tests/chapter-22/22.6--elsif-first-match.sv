// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c22_dir.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: elsif_first_match
:description: only the first true branch of a conditional chain is compiled, also inside skipped groups
:tags: 22.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define B
`define C

module top;
  int n;

  initial begin
    n = 0;
`ifdef A
    n = n + 1;
`elsif B
    n = n + 10;
`elsif C
    n = n + 100;
`else
    n = n + 1000;
`endif

`ifdef A
  `ifdef B
    n = n + 10000;
  `else
    n = n + 20000;
  `endif
`else
    n = n + 2;
`endif

    n = n + `ifdef B 5 `else 7 `endif ;
    $display(":assert: (%0d == 17)", n);
  end
endmodule
