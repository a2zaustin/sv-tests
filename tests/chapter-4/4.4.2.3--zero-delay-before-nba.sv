// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c04_sched.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: zero_delay_before_nba
:description: a #0 delay resumes in the inactive region, before nonblocking updates of the same time slot
:tags: 4.4.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a;
  logic r1, r2, r3;

  initial begin
    a = 0;
    a <= 1;
    #0 r1 = a;
    #0 r2 = a;
    #1 r3 = a;
    $display(":assert: ('%b' == '0')", r1);
    $display(":assert: ('%b' == '0')", r2);
    $display(":assert: ('%b' == '1')", r3);
  end
endmodule
