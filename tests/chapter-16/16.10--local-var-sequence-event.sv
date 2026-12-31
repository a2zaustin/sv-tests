// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2283


/*
:name: local_var_sequence_event
:description: overlapping attempts of a sequence event have local variables of their own
:tags: 16.10 9.4.2.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  sequence s_two;
    int v;
    @(posedge clk) (1'b1, v = cyc) ##2 cyc == v + 2;
  endsequence
  sequence s_init;
    int v = cyc;
    @(posedge clk) 1'b1 ##1 cyc == v + 1;
  endsequence
  sequence s_never;
    int v;
    @(posedge clk) (1'b1, v = cyc) ##1 cyc == v;
  endsequence

  int n_two = 0, n_init = 0, n_never = 0;
  always @(s_two) n_two++;
  always @(s_init) n_init++;
  always @(s_never) n_never++;

  initial begin
    #78;
    $display(":assert: (%0d == 6)", n_two);
    $display(":assert: (%0d == 7)", n_init);
    $display(":assert: (%0d == 0)", n_never);
    $finish;
  end
endmodule
