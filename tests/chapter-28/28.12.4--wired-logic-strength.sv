// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_strength_equal_strength.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: wired_logic_strength
:description: wired nets apply their function to drivers of equal strength only
:tags: 28.12.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic lo = 0, hi = 1, un = 1'bx;
  wand w1, w2, w3;
  wor o1, o2, o3;

  buf (w1, lo), (w1, hi);
  buf (w2, lo), (w2, un);
  buf (weak0, weak1) (w3, lo);
  buf (strong0, strong1) (w3, hi);

  buf (o1, lo), (o1, hi);
  buf (o2, hi), (o2, un);
  buf (weak0, weak1) (o3, hi);
  buf (strong0, strong1) (o3, lo);

  initial begin
    #1;
    $display(":assert: ('%b' == '0')", w1);
    $display(":assert: ('%b' == '0')", w2);
    $display(":assert: ('%b' == '1')", w3);
    $display(":assert: ('%b' == '1')", o1);
    $display(":assert: ('%b' == '1')", o2);
    $display(":assert: ('%b' == '0')", o3);
  end
endmodule
