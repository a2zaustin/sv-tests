// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1524


/*
:name: fork_child_before_nba
:description: a forked process started after a clock edge runs before the nonblocking updates of that time slot
:tags: 4.4.2.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic clk = 0;
  logic st = 0;
  logic first = 1'bx;
  int caught = 0;

  initial #5 clk = 1;

  initial begin
    @(posedge clk);
    st <= 1;
    fork
      begin
        first = st;
        @(posedge st);
        caught = 1;
      end
    join_none
    #10;
    $display(":assert: ('%b' == '0')", first);
    $display(":assert: (%0d == 1)", caught);
  end
endmodule
