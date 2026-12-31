// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_pulse.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_pulse_rejection
:description: by default a pulse shorter than the path delay is filtered out
:tags: 30.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, output y);
  buf (y, a);
  specify
    (a => y) = 6;
  endspecify
endmodule

module top;
  logic a;
  wire y;
  int changes = 0;

  cell_t u (a, y);
  always @(y) if ($time > 10) changes++;

  initial begin
    a = 0;
    #20 a = 1;
    #4 a = 0;
    #20 $display(":assert: (%0d == 0)", changes);
    $display(":assert: ('%b' == '0')", y);
    a = 1;
    #8 a = 0;
    #20 $display(":assert: (%0d == 2)", changes);
    $display(":assert: ('%b' == '0')", y);
  end
endmodule
