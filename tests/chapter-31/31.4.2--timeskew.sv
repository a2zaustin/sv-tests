// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c31_more.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: timing_timeskew
:description: $timeskew reports when the limit passes, or at the data event with the event flag
:tags: 31.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b);
  reg n1 = 0;
  int c_n1 = 0;
  reg n2 = 0;
  int c_n2 = 0;
  always @(n1) if ($time > 0) c_n1++;
  always @(n2) if ($time > 0) c_n2++;
  specify
    $timeskew(posedge a, posedge b, 5, n1);
    $timeskew(posedge a, posedge b, 5, n2, 1);
  endspecify
endmodule

module top;
  logic a = 0, b = 0;

  cell_t u (a, b);

  initial begin
    // b in time
    #10 a = 1;
    #3 b = 1;
    #10 $display(":assert: (%0d == 0)", u.c_n1);
    $display(":assert: (%0d == 0)", u.c_n2);
    a = 0; b = 0;
    #20 a = 1;
    #4 $display(":assert: (%0d == 0)", u.c_n1);
    // the time limit has passed, b has not changed yet
    #3 $display(":assert: (%0d == 1)", u.c_n1);
    $display(":assert: (%0d == 0)", u.c_n2);
    #3 b = 1;
    #1 $display(":assert: (%0d == 1)", u.c_n1);
    $display(":assert: (%0d == 1)", u.c_n2);
  end
endmodule
