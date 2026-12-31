// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1989


/*
:name: sequence_matched
:description: matched carries the end point of a sequence to the next tick of another clock
:tags: 16.13.5 16.13.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit c1 = 0, c2 = 0;
  always #5 c1 = ~c1;  // rises at 5, 15, 25, ...
  always #7 c2 = ~c2;  // rises at 7, 21, 35, ...

  bit a = 1, b = 0;
  initial begin
    #10 a = 0; b = 1;
    #10 b = 0;
  end

  sequence s;
    @(posedge c1) a ##1 b;  // ends at 15
  endsequence

  int hits = 0, t_hit = 0;
  cover property (@(posedge c2) s.matched)
    begin hits++; t_hit = $time; end

  initial begin
    #48;
    $display(":assert: (%0d == 1)", hits);
    $display(":assert: (%0d == 21)", t_hit);
    $finish;
  end
endmodule
