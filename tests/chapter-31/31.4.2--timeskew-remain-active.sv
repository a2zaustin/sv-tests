// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/690


/*
:name: timing_timeskew_remain_active
:description: a false condition ends a $timeskew window unless remain_active_flag is set
:tags: 31.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b, input mode);
  reg n1 = 0;
  int c_n1 = 0;
  reg n2 = 0;
  int c_n2 = 0;
  always @(n1) if ($time > 0) c_n1++;
  always @(n2) if ($time > 0) c_n2++;
  specify
    $timeskew(posedge a &&& mode, posedge b, 30, n1, 0, 0);
    $timeskew(posedge a &&& mode, posedge b, 30, n2, 0, 1);
  endspecify
endmodule

module top;
  logic a = 0, b = 0, mode = 1;

  cell_t u (a, b, mode);

  initial begin
    #10 a = 1;
    #5 a = 0;
    #5 mode = 0;
    // a second reference event whose condition is false
    #5 a = 1;
    #35;
    $display(":assert: (%0d == 0)", u.c_n1);
    $display(":assert: (%0d == 1)", u.c_n2);
  end
endmodule
