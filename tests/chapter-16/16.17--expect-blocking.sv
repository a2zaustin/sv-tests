// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/830


/*
:name: expect_blocking
:description: expect blocks the process until its property succeeds or fails
:tags: 16.17
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc == 2;
  int res_pass = 0, res_fail = 0, t_pass = 0, t_fail = 0;
  initial begin
    expect (@(posedge clk) ##[1:10] a) res_pass = 1; else res_pass = 2;
    t_pass = $time;
    expect (@(posedge clk) ##1 a) res_fail = 1; else res_fail = 2;
    t_fail = $time;
  end

  initial begin
    #78;
    $display(":assert: (%0d == 1)", res_pass);
    $display(":assert: (%0d == 25)", t_pass);
    $display(":assert: (%0d == 2)", res_fail);
    $display(":assert: (%0d == 45)", t_fail);
    $finish;
  end
endmodule
