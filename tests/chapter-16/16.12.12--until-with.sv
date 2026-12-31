// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/607


/*
:name: until_with
:description: overlapping and nonoverlapping until property operators
:tags: 16.12.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  // both ranges end when q holds, a holds at that tick in the second one only
  wire go = cyc inside {0, 4};
  logic [0:7] av = 8'b1100_1110;
  logic [0:7] qv = 8'b0010_0010;
  wire a = av[cyc];
  wire q = qv[cyc];

  int f_until = 0, f_s_until = 0, f_with = 0, f_s_with = 0, f_never = 0;
  assert property (@(posedge clk) go |-> a until q) else f_until++;
  assert property (@(posedge clk) go |-> a s_until q) else f_s_until++;
  assert property (@(posedge clk) go |-> a until_with q) else f_with++;
  assert property (@(posedge clk) go |-> a s_until_with q) else f_s_with++;
  assert property (@(posedge clk) go |-> a until 1'b0) else f_never++;

  initial begin
    #78;
    $display(":assert: (%0d == 0)", f_until);
    $display(":assert: (%0d == 0)", f_s_until);
    $display(":assert: (%0d == 1)", f_with);
    $display(":assert: (%0d == 1)", f_s_with);
    $display(":assert: (%0d == 2)", f_never);
    $finish;
  end
endmodule
