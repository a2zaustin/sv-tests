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
:name: path_condition_lsb
:description: the least significant bit of a path condition is its result
:tags: 30.4.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_t(input a, input [1:0] v, output y);
  buf (y, a);
  specify
    if (v) (a => y) = 3;
    ifnone (a => y) = 7;
  endspecify
endmodule

module top;
  logic a;
  logic [1:0] v;
  wire y;
  int t0, t1;

  cell_t u (a, v, y);
  always @(y) t1 = $time;

  initial begin
    a = 0; v = 2'b01;
    #20 t0 = $time; a = 1;
    #20 $display(":assert: (%0d == 3)", t1 - t0);
    v = 2'b10;
    #20 t0 = $time; a = 0;
    #20 $display(":assert: (%0d == 7)", t1 - t0);
  end
endmodule
