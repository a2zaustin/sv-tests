// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/666
// Based on https://github.com/aionhw/xezim-core/issues/706
// Based on https://github.com/aionhw/xezim-core/issues/707


/*
:name: sequence_event_args
:description: event expressions as actual and default arguments of an event formal
:tags: 16.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  sequence s(event e = posedge clk);
    @(e) 1'b1;
  endsequence

  int n_default = 0, n_neg = 0, n_list = 0, n_group = 0;
  cover property (s()) n_default++;
  cover property (s(negedge clk)) n_neg++;
  cover property (s(posedge clk or negedge clk)) n_list++;
  cover property (s((clk or negedge clk))) n_group++;

  initial begin
    #78;
    $display(":assert: (%0d == 8)", n_default);
    $display(":assert: (%0d == 7)", n_neg);
    $display(":assert: (%0d == 15)", n_list);
    $display(":assert: (%0d == 15)", n_group);
    $finish;
  end
endmodule
