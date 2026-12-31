// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1593
// Based on https://github.com/aionhw/xezim/issues/1620
// Based on https://github.com/aionhw/xezim/issues/705


/*
:name: output_argument_initial_value
:description: an output argument starts at its default value in an automatic task and is retained in a static one
:tags: 13.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit [3:0] a, b;
  int fresh_seen [2];
  int static_seen [2];

  task automatic fresh(input int call, output bit [3:0] o);
    fresh_seen[call] = o;
    o = 4;
  endtask

  task static remember(input int call, output bit [3:0] o);
    static_seen[call] = o;
    o = o + 1;
  endtask

  initial begin
    // the value of the actual is never copied in
    a = 9;
    fresh(0, a);
    fresh(1, a);
    $display(":assert: (%0d == 0)", fresh_seen[0]);
    $display(":assert: (%0d == 0)", fresh_seen[1]);
    a = 9;
    b = 9;
    remember(0, a);
    remember(1, b);
    $display(":assert: (%0d == 0)", static_seen[0]);
    $display(":assert: (%0d == 1)", static_seen[1]);
    $display(":assert: (%0d == 1)", a);
    $display(":assert: (%0d == 2)", b);
  end
endmodule
