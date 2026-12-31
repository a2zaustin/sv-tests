// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_delay.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: gate_rise_fall_turnoff_delays
:description: delay selected for each output transition of a gate
:tags: 28.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a, en;
  wire o1, o2, o3;
  int t, t1, t2, t3;

  buf #(3, 6) g1 (o1, a);
  bufif1 #(4, 6) g2 (o2, a, en);
  bufif1 #(3, 5, 8) g3 (o3, a, en);

  always @(o1) t1 = $time;
  always @(o2) t2 = $time;
  always @(o3) t3 = $time;

  initial begin
    a = 0; en = 1;
    #20 t = $time; a = 1;
    #15;
    $display(":assert: (%0d == 3)", t1 - t);
    $display(":assert: (%0d == 4)", t2 - t);
    $display(":assert: (%0d == 3)", t3 - t);
    #5 t = $time; a = 0;
    #15;
    $display(":assert: (%0d == 6)", t1 - t);
    $display(":assert: (%0d == 6)", t2 - t);
    $display(":assert: (%0d == 5)", t3 - t);
    // to z: the third delay, or the smaller of two delays
    #5 t = $time; en = 0;
    #15;
    $display(":assert: ('%b' == 'zz')", {o2, o3});
    $display(":assert: (%0d == 4)", t2 - t);
    $display(":assert: (%0d == 8)", t3 - t);
    #5 t = $time; en = 1;
    #15;
    $display(":assert: (%0d == 6)", t2 - t);
    $display(":assert: (%0d == 5)", t3 - t);
    // to x: the smallest delay
    #5 t = $time; a = 1'bx;
    #15;
    $display(":assert: ('%b' == 'xxx')", {o1, o2, o3});
    $display(":assert: (%0d == 3)", t1 - t);
    $display(":assert: (%0d == 4)", t2 - t);
    $display(":assert: (%0d == 3)", t3 - t);
  end
endmodule
