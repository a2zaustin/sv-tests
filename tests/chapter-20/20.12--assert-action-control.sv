// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c16_ctl.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: assert_action_control
:description: $assertpassoff and $assertfailoff disable the action blocks
:tags: 20.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int passes = 0;
  int fails = 0;

  task run();
    assert (1) passes++; else fails++;
    assert (0) passes++; else fails++;
  endtask

  initial begin
    run();
    $assertpassoff;
    run();
    $display(":assert: (%0d == 1)", passes);
    $display(":assert: (%0d == 2)", fails);
    $assertpasson;
    $assertfailoff;
    run();
    $display(":assert: (%0d == 2)", passes);
    $display(":assert: (%0d == 2)", fails);
    $assertfailon;
    // control_type 4 is Off, 3 is On
    $assertcontrol(4);
    run();
    $display(":assert: (%0d == 2)", passes);
    $assertcontrol(3);
    run();
    $display(":assert: (%0d == 3)", passes);
    $display(":assert: (%0d == 3)", fails);
  end
endmodule
