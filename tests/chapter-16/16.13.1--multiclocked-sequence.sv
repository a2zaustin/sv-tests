// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2002
// Based on https://github.com/aionhw/xezim-core/issues/260


/*
:name: multiclocked_sequence
:description: a multiclocked sequence continues at the next tick of the second clock
:tags: 16.13.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit c1 = 0, c2 = 0;
  always #5 c1 = ~c1;  // rises at 5, 15, 25, ...
  always #7 c2 = ~c2;  // rises at 7, 21, 35, ...

  bit a = 1, b = 1, c = 0;
  initial begin
    #10 a = 0; b = 0;  // a holds at 5 and b at 7 only
    #10 c = 1;         // c holds at 21 only
    #2 c = 0;
  end

  int n_next = 0, n_delay = 0;
  int t_next = 0, t_delay = 0;
  cover property (@(posedge c1) a ##1 @(posedge c2) b)
    begin n_next++; t_next = $time; end
  cover property (@(posedge c1) a ##1 @(posedge c2) ##1 c)
    begin n_delay++; t_delay = $time; end

  initial begin
    #48;
    $display(":assert: (%0d == 1)", n_next);
    $display(":assert: (%0d == 7)", t_next);
    $display(":assert: (%0d == 1)", n_delay);
    $display(":assert: (%0d == 21)", t_delay);
    $finish;
  end
endmodule
