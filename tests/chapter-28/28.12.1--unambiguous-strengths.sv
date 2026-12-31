// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/063


/*
:name: unambiguous_strengths
:description: the stronger signal wins and equal opposite signals give x, in a child module too
:tags: 28.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub;
  logic a = 0, b = 1;
  wire w1, w2, w3, w4;

  buf (strong0, strong1) g1 (w1, a);
  buf (weak0, weak1) g2 (w1, b);

  buf (pull0, pull1) g3 (w2, a);
  assign (pull0, pull1) w2 = b;

  assign (weak0, weak1) w3 = b;
  assign (pull0, pull1) w3 = b;

  // strength is taken per value: strong 0, weak 1
  buf (strong0, weak1) g4 (w4, b);
  assign (pull0, pull1) w4 = a;
endmodule

module top;
  sub u ();

  initial begin
    #1;
    $display(":assert: ('%v' == 'St0')", u.w1);
    $display(":assert: ('%v' == 'PuX')", u.w2);
    $display(":assert: ('%v' == 'Pu1')", u.w3);
    $display(":assert: ('%v' == 'Pu0')", u.w4);
    u.a = 1; u.b = 0;
    #1;
    $display(":assert: ('%v' == 'St1')", u.w1);
    $display(":assert: ('%v' == 'PuX')", u.w2);
    $display(":assert: ('%v' == 'Pu0')", u.w3);
    $display(":assert: ('%v' == 'St0')", u.w4);
  end
endmodule
