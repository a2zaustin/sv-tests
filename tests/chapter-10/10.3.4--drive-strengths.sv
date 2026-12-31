// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1871


/*
:name: cont_assign_drive_strengths
:description: drive strengths on continuous assignments to scalar nets
:tags: 10.3.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  wire hz, lo, strong_wins, pull_wins, tie;

  assign (strong0, highz1) hz = 1'b1;
  assign (strong0, highz1) lo = 1'b0;

  assign (pull0, pull1) strong_wins = 1'b1;
  assign (strong0, strong1) strong_wins = 1'b0;

  assign (pull0, pull1) pull_wins = 1'b1;
  assign (weak0, weak1) pull_wins = 1'b0;

  assign (pull0, pull1) tie = 1'b1;
  assign (pull0, pull1) tie = 1'b0;

  initial begin
    #1;
    $display(":assert: ('%b' == 'z')", hz);
    $display(":assert: ('%b' == '0')", lo);
    $display(":assert: ('%b' == '0')", strong_wins);
    $display(":assert: ('%b' == '1')", pull_wins);
    $display(":assert: ('%b' == 'x')", tie);
  end
endmodule
