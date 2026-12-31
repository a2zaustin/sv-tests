// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/426


/*
:name: cont_assign_concat_multiple_drivers
:description: nets driven through a concatenation resolve with their other drivers
:tags: 10.3.2
:type: simulation elaboration parsing
*/
module top;
  wire [1:0] p, q;
  wor  [1:0] x;
  wand [1:0] y;

  assign {p, q} = 4'b0110;
  assign p = 2'bzz;
  assign {x, y} = 4'b0110;
  assign x = 2'b10;
  assign y = 2'b01;

  initial begin
    #1;
    $display(":assert: ('%b' == '01')", p);
    $display(":assert: ('%b' == '10')", q);
    $display(":assert: ('%b' == '11')", x);
    $display(":assert: ('%b' == '00')", y);
  end
endmodule
