// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/694


/*
:name: path_and_distributed_delay
:description: the larger of the path delay and the distributed delay applies
:tags: 30.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module cell_short(input a, output y);
  wire m;
  buf #2 (m, a);
  buf (y, m);
  specify
    (a => y) = 6;
  endspecify
endmodule

module cell_long(input a, output y);
  wire m;
  buf #9 (m, a);
  buf (y, m);
  specify
    (a => y) = 6;
  endspecify
endmodule

module top;
  logic a;
  wire y1, y2;
  int t0, t1, t2;

  cell_short u1 (a, y1);
  cell_long u2 (a, y2);
  always @(y1) t1 = $time;
  always @(y2) t2 = $time;

  initial begin
    a = 0;
    #30 t0 = $time; a = 1;
    #30;
    $display(":assert: (%0d == 6)", t1 - t0);
    $display(":assert: (%0d == 9)", t2 - t0);
    $display(":assert: ('%b' == '11')", {y1, y2});
  end
endmodule
