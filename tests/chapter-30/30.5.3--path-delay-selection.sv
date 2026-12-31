// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_spec.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_delay_selection
:description: the input that changed selects the path, the smaller delay if several did
:tags: 30.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b, output y);
  and (y, a, b);
  specify
    (a => y) = 4;
    (b => y) = 9;
  endspecify
endmodule

module top;
  logic a, b;
  wire y;
  int t0, t1;

  cell_t u (a, b, y);
  always @(y) t1 = $time;

  initial begin
    a = 1; b = 1;
    #20 t0 = $time; a = 0;
    #20 $display(":assert: (%0d == 4)", t1 - t0);
    a = 1;
    #20 t0 = $time; b = 0;
    #20 $display(":assert: (%0d == 9)", t1 - t0);
    b = 1;
    #20 t0 = $time; {a, b} = 2'b00;
    #20 $display(":assert: (%0d == 4)", t1 - t0);
    $display(":assert: ('%b' == '0')", y);
  end
endmodule
