// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2026
// Based on https://github.com/aionhw/xezim/issues/3234


/*
:name: short_circuit_implication_conditional
:description: short circuiting of the implication and conditional operators
:tags: 11.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class box;
    int v = 1;
  endclass

  int taken = 0, skipped = 0;
  logic one = 1, zero = 0;
  logic r1, r2;
  int r3, r4;
  box h = null;

  function automatic int count_taken();
    taken++;
    return 1;
  endfunction
  function automatic int count_skipped();
    skipped++;
    return 1;
  endfunction

  initial begin
    r1 = (zero -> count_skipped());
    r2 = (one -> count_taken());
    r3 = one ? count_taken() : count_skipped();
    r4 = (h != null) ? h.v : 5;
    $display(":assert: ('%b%b' == '11')", r1, r2);
    $display(":assert: (%0d == 1)", r3);
    $display(":assert: (%0d == 5)", r4);
    $display(":assert: (%0d == 2)", taken);
    $display(":assert: (%0d == 0)", skipped);
  end
endmodule
