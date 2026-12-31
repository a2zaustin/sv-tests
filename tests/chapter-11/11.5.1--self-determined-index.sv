// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2405


/*
:name: select_self_determined_index
:description: select indices and widths wrap at their own width
:tags: 11.5.1
:type: simulation elaboration parsing
*/
module top;
  logic [7:0] d = 8'b1010_0110;
  logic [0:7] a = 8'b1010_0110;
  logic [7:0] n = 8'h00;
  logic [7:0] r;
  logic bit2, bit6;

  // 3'd6 + 3'd4 is 3'd2 and -3'd2 is 3'd6
  assign bit2 = d[(3'd6 + 3'd4)];
  assign bit6 = a[-3'd2];
  // 2'd3 + 2'd3 is 2'd2
  assign r = d[1 +: (2'd3 + 2'd3)];

  initial begin
    n[2 +: (2'd3 + 2'd3)] = '1;
    #1;
    $display(":assert: ('%b' == '1')", bit2);
    $display(":assert: ('%b' == '1')", bit6);
    $display(":assert: ('%b' == '00000011')", r);
    $display(":assert: ('%b' == '00001100')", n);
  end
endmodule
