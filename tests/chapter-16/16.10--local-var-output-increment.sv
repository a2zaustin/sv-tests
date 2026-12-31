// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3028


/*
:name: local_var_output_increment
:description: an incremented local output argument of a sequence flows out to the actual argument
:tags: 16.10 16.8.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  wire a = cyc inside {1, 2, 3};

  // x is the number of ticks at which a holds
  sequence s(local output int x);
    ($rose(a), x = 1) ##1 (a, x++)[*0:$] ##1 !a;
  endsequence
  property p(int v);
    int n;
    s(n) |-> n == v;
  endproperty

  int f_three = 0, f_one = 0;
  assert property (@(posedge clk) p(3)) else f_three++;
  assert property (@(posedge clk) p(1)) else f_one++;

  initial begin
    #78;
    $display(":assert: (%0d == 0)", f_three);
    $display(":assert: (%0d == 1)", f_one);
    $finish;
  end
endmodule
