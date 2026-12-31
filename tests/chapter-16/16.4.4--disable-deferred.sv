// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2959


/*
:name: disable_deferred
:description: disabling a deferred assertion or its procedure cancels the pending reports
:tags: 16.4.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit bad = 0, ok = 0, clear = 0;
  int fails1 = 0, fails2 = 0;
  function void fail1(); fails1++; endfunction
  function void fail2(); fails2++; endfunction

  always @(bad or ok) begin : b1
    a1: assert #0 (!bad) else fail1();
    if (ok) disable a1;
  end

  always @(bad) begin : b2
    a2: assert #0 (!bad) else fail2();
  end
  always @(clear) begin : b3
    disable b2;
  end

  initial begin
    #10 ok = 1; bad = 1;   // a1 is disabled, a2 fails
    #10 ok = 0; bad = 0;
    #10 bad = 1;           // a1 fails, the report of a2 is flushed
    #0 clear = 1;
  end

  initial begin
    #45;
    $display(":assert: (%0d == 1)", fails1);
    $display(":assert: (%0d == 1)", fails2);
    $finish;
  end
endmodule
