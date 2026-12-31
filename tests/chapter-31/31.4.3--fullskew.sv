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
:name: timing_fullskew
:description: $fullskew has one limit for each order of its two events
:tags: 31.4.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b);
  reg n = 0;
  int c_n = 0;
  always @(n) if ($time > 0) c_n++;
  specify
    $fullskew(posedge a, posedge b, 5, 8, n);
  endspecify
endmodule

module top;
  logic a = 0, b = 0;

  // only the reference event occurs in u1, only the data event in u2
  cell_t u1 (a, 1'b0);
  cell_t u2 (1'b0, b);

  initial begin
    #10 a = 1; b = 1;
    #4 $display(":assert: (%0d == 0)", u1.c_n);
    #3 $display(":assert: (%0d == 1)", u1.c_n);
    $display(":assert: (%0d == 0)", u2.c_n);
    #3 $display(":assert: (%0d == 1)", u2.c_n);
    $display(":assert: (%0d == 1)", u1.c_n);
  end
endmodule
