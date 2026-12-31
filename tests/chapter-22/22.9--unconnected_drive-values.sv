// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c22_more.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: unconnected_drive_values
:description: unconnected inputs are pulled to the value selected by the unconnected_drive directive
:tags: 22.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`unconnected_drive pull1
module high (input wire a, output wire y);
  assign y = a;
endmodule

module high_user (output wire y);
  high u (.a(), .y(y));
endmodule

`unconnected_drive pull0
module low (input wire a, output wire y);
  assign y = a;
endmodule

module low_user (output wire y);
  low u (.a(), .y(y));
endmodule
`nounconnected_drive

module top;
  wire y0, y1;
  low_user u0 (.y(y0));
  high_user u1 (.y(y1));

  initial begin
    #1;
    $display(":assert: ('%b' == '0')", y0);
    $display(":assert: ('%b' == '1')", y1);
  end
endmodule
