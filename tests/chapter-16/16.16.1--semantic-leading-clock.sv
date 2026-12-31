// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3213


/*
:name: semantic_leading_clock
:description: a multiclocked property without an explicit leading clock
:tags: 16.16.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit c1 = 0, c2 = 0;
  always #5 c1 = ~c1;  // rises at 5, 15, 25, ...
  always #7 c2 = ~c2;  // rises at 7, 21, 35, ...

  bit a = 1, b = 1, c = 0;
  initial #10 a = 0;

  int hits = 0, fails = 0, t_fail = 0;
  cover property ((@(posedge c1) a) ##1 (@(posedge c2) b)) hits++;
  // a holds at 5, b at 7, and c is checked at 15
  assert property ((@(posedge c1) a) ##1 (@(posedge c2) b) |=> @(posedge c1) c)
    else begin fails++; t_fail = $time; end

  initial begin
    #48;
    $display(":assert: (%0d == 1)", hits);
    $display(":assert: (%0d == 1)", fails);
    $display(":assert: (%0d == 15)", t_fail);
    $finish;
  end
endmodule
