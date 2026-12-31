// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1354


/*
:name: nba_of_current_value
:description: a delayed nonblocking assignment of the current value is still scheduled and overwrites a later blocking write
:tags: 4.9.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic q;
  logic before_update, after_update;

  initial begin
    q = 0;
    q <= #5 0;
    #1 q = 1;
    #1 before_update = q;
    #5 after_update = q;
    $display(":assert: ('%b' == '1')", before_update);
    $display(":assert: ('%b' == '0')", after_update);
  end
endmodule
