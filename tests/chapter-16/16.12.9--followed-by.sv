// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/375
// Based on https://github.com/aionhw/xezim/issues/395


/*
:name: followed_by
:description: followed-by operators fail when the antecedent does not match
:tags: 16.12.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  logic [0:7] av = 8'b1101_1001;
  logic [0:7] bv = 8'b1011_1011;
  wire a = av[cyc];
  wire b = bv[cyc];

  int p_ov = 0, f_ov = 0, p_non = 0, f_non = 0;
  assert property (@(posedge clk) a #-# b) p_ov++; else f_ov++;
  // the attempt that starts at the last tick is still pending
  assert property (@(posedge clk) a #=# b) p_non++; else f_non++;

  initial begin
    #78;
    $display(":assert: (%0d == 4)", p_ov);
    $display(":assert: (%0d == 4)", f_ov);
    $display(":assert: (%0d == 2)", p_non);
    $display(":assert: (%0d == 5)", f_non);
    $finish;
  end
endmodule
