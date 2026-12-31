// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_spec.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_three_delays
:description: a path with three delays, given as rise, fall and turn-off
:tags: 30.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input en, output y);
  bufif1 (y, a, en);
  specify
    specparam rise = 3, fall = rise + 2;
    (a, en *> y) = (rise, fall, 8);
  endspecify
endmodule

module top;
  logic a, en;
  wire y;
  int t0, t1;

  cell_t u (a, en, y);
  always @(y) t1 = $time;

  initial begin
    a = 0; en = 1;
    #20 t0 = $time; a = 1;
    #20 $display(":assert: (%0d == 3)", t1 - t0);
    t0 = $time; en = 0;
    #20 $display(":assert: (%0d == 8)", t1 - t0);
    t0 = $time; en = 1;
    #20 $display(":assert: (%0d == 3)", t1 - t0);
    t0 = $time; a = 0;
    #20 $display(":assert: (%0d == 5)", t1 - t0);
    t0 = $time; en = 0;
    #20 $display(":assert: (%0d == 8)", t1 - t0);
    t0 = $time; en = 1;
    #20 $display(":assert: (%0d == 5)", t1 - t0);
  end
endmodule
