// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2983


/*
:name: match_call_count
:description: a subroutine attached to a sequence is called once for each match, with sampled arguments
:tags: 16.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit clk = 0;
  int cyc = 0;  // sampled as n at the n-th posedge of clk, counting from 0
  always #5 clk = ~clk;
  always @(negedge clk) cyc++;

  int q = 0;
  always @(posedge clk) q <= q + 1;

  int calls = 0, sum = 0, unused = 0;
  function void hit(int v); calls++; sum += v; endfunction
  function void hit_unused(); unused++; endfunction

  property p;
    @(posedge clk) (1'b1, hit(q));
  endproperty
  assert property (p);

  // not used by any assertion or event control
  sequence s_unused;
    @(posedge clk) (1'b1, hit_unused());
  endsequence

  initial begin
    #48;
    $display(":assert: (%0d == 5)", calls);
    $display(":assert: (%0d == 10)", sum);
    $display(":assert: (%0d == 0)", unused);
    $finish;
  end
endmodule
