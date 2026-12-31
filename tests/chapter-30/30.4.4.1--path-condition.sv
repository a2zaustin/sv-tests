// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/871


/*
:name: path_condition
:description: a false path condition selects ifnone, and an x condition counts as true
:tags: 30.4.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input b, output y);
  buf (y, a);
  specify
    if (~b) (a => y) = 3;
    ifnone (a => y) = 7;
  endspecify
endmodule

module top;
  logic a, b;
  wire y;
  int t0, t1;

  cell_t u (a, b, y);
  always @(y) t1 = $time;

  initial begin
    a = 0; b = 0;
    #20 t0 = $time; a = 1;
    #20 $display(":assert: (%0d == 3)", t1 - t0);
    b = 1;
    #20 t0 = $time; a = 0;
    #20 $display(":assert: (%0d == 7)", t1 - t0);
    b = 1'bx;
    #20 t0 = $time; a = 1;
    #20 $display(":assert: (%0d == 3)", t1 - t0);
  end
endmodule
