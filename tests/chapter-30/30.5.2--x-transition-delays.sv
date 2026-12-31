// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c30_spec.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: path_x_transition_delays
:description: transitions to x take the smallest delay and transitions from x the largest
:tags: 30.5.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input en, output y);
  bufif1 (y, a, en);
  specify
    // 0->1, 1->0, 0->z, z->1, 1->z, z->0
    (a, en *> y) = (4, 9, 3, 7, 5, 6);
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
    // 0->x: min(0->1, 0->z)
    #20 t0 = $time; a = 1'bx;
    #20 $display(":assert: (%0d == 3)", t1 - t0);
    // x->1: max(0->1, z->1)
    t0 = $time; a = 1;
    #20 $display(":assert: (%0d == 7)", t1 - t0);
    // 1->x: min(1->0, 1->z)
    t0 = $time; a = 1'bx;
    #20 $display(":assert: (%0d == 5)", t1 - t0);
    // x->0: max(1->0, z->0)
    t0 = $time; a = 0;
    #20 $display(":assert: (%0d == 9)", t1 - t0);
    en = 0;
    #20 a = 1'bx;
    // z->x: min(z->1, z->0)
    #20 t0 = $time; en = 1;
    #20 $display(":assert: (%0d == 6)", t1 - t0);
    // x->z: max(1->z, 0->z)
    t0 = $time; en = 0;
    #20 $display(":assert: (%0d == 5)", t1 - t0);
    $display(":assert: ('%b' == 'z')", y);
  end
endmodule
