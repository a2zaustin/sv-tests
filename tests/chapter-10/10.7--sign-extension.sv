// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3188
// Based on https://github.com/aionhw/xezim/issues/2493


/*
:name: assignment_sign_extension
:description: extension and truncation follow the type of the right-hand side
:tags: 10.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class box;
    logic [15:0] m = 0;
  endclass

  logic signed [1:0] neg = -2;
  logic        [1:0] pos = 2'b10;
  logic        [7:0] from_neg, from_pos;
  logic signed [3:0] narrow;
  logic       [15:0] vec = 0;
  struct { logic [15:0] m; } s;
  box c = new;

  initial begin
    from_neg = neg;
    from_pos = pos;
    narrow = 8'h1f;
    vec[7:4] = neg;
    s.m = 0;
    s.m[7:4] = neg;
    c.m[7:4] = neg;
    $display(":assert: ('%h' == 'fe')", from_neg);
    $display(":assert: ('%h' == '02')", from_pos);
    $display(":assert: (%0d == -1)", narrow);
    $display(":assert: ('%h %h %h' == '00e0 00e0 00e0')", vec, s.m, c.m);
  end
endmodule
