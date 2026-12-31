// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/gates/timing_checks_kinds.rs
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_skew
:description: $skew reports a data event later than the limit after the reference event
:tags: 31.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $skew(posedge a, posedge b, 4, n);
  endspecify
endmodule

module top;
  logic a = 0, b = 0;

  cell_t u (a, b);

  initial begin
    #10 a = 1;
    #4 b = 1;
    #1 $display(":assert: (%0d == 0)", u.c_n);
    a = 0; b = 0;
    #15 a = 1;
    // event-based: nothing until b changes
    #6 $display(":assert: (%0d == 0)", u.c_n);
    b = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n);
  end
endmodule
