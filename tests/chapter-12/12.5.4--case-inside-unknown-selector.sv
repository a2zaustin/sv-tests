// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c12_proc.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: case_inside_unknown_selector
:description: case-inside treats x and z as do-not-care in the items but not in the case expression
:tags: 12.5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [3:0] sel;
  int r;

  initial begin
    sel = 4'b1x11;
    case (sel) inside
      4'b1011: r = 1;
      4'b1?11: r = 2;
      default: r = 3;
    endcase
    $display(":assert: (%0d == 2)", r);
  end
endmodule
