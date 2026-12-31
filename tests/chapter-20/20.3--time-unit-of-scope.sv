// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1202
// Based on https://github.com/aionhw/xezim/issues/1381


/*
:name: time_unit_of_scope
:description: time functions use the time unit of the module that calls them
:tags: 20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child(output bit ready);
  timeunit 1ps;
  timeprecision 1ps;
  real seen;

  initial begin
    ready = 0;
    #3000 ready = 1;
    seen = $realtime;
  end
endmodule

module top;
  timeunit 1ns;
  timeprecision 1ps;
  wire ready;
  real from_assign, from_comb;

  child u(ready);

  // Both are evaluated because the child changes "ready" at 3 ns.
  assign from_assign = ready ? $realtime : 0.0;
  always_comb from_comb = ready ? $realtime : 0.0;

  initial begin
    #4;
    $display(":assert: (%f == 3.0)", from_assign);
    $display(":assert: (%f == 3.0)", from_comb);
    $display(":assert: (%f == 3000.0)", u.seen);
    $display(":assert: (%0d == 4)", $time);
  end
endmodule
