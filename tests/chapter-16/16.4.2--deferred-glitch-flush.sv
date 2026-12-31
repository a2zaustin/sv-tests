// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1431


/*
:name: deferred_glitch_flush
:description: a deferred assertion report is flushed when its always_comb runs again in the same time step
:tags: 16.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module check(input logic a, bad);
  logic not_a;
  int fails = 0;
  function void fail(); fails++; endfunction

  always_comb not_a = !a;
  // may see the old not_a first, but then runs again in the same time step
  always_comb assert #0 (not_a != a && !bad) else fail();
endmodule

module top;
  logic a = 0, bad = 0;
  // each instance has pending reports of its own
  check c0(a, 1'b0);
  check c1(a, bad);

  initial begin
    repeat (4) #10 a = !a;
    #10 bad = 1;
    #10 bad = 0;
  end

  initial begin
    #75;
    $display(":assert: (%0d == 0)", c0.fails);
    $display(":assert: (%0d == 1)", c1.fails);
    $finish;
  end
endmodule
