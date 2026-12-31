// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/345
// Based on https://github.com/aionhw/xezim/issues/350


/*
:name: static_block_variable
:description: a variable of an always block is static and separate from the same name in another block
:tags: 6.21
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic clk = 0;
  int seen_a, seen_b;

  always @(posedge clk) begin : a
    int count;
    count = count + 1;
    seen_a = count;
  end

  always @(posedge clk) begin : b
    static int count = 10;
    count = count + 1;
    seen_b = count;
  end

  initial begin
    repeat (3) begin
      #1 clk = 1;
      #1 clk = 0;
    end
    $display(":assert: (%0d == 3)", seen_a);
    $display(":assert: (%0d == 13)", seen_b);
  end
endmodule
