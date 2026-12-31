// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2474
// Based on https://github.com/aionhw/xezim/issues/2994


/*
:name: conditional_pattern_scope
:description: a pattern identifier is visible in the first branch of a conditional expression
:tags: 12.6.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef union tagged {
    void Empty;
    int Data;
  } item_t;

  item_t item;
  logic clk = 0;
  int q, direct;

  always @(posedge clk)
    q <= item matches tagged Data .n ? n + 1 : -1;

  initial begin
    item = tagged Data 42;
    direct = item matches tagged Data .n ? n + 2 : -1;
    #1 clk = 1;
    #1;
    $display(":assert: (%0d == 44)", direct);
    $display(":assert: (%0d == 43)", q);
    clk = 0;
    item = tagged Empty;
    #1 clk = 1;
    #1;
    $display(":assert: (%0d == -1)", q);
  end
endmodule
