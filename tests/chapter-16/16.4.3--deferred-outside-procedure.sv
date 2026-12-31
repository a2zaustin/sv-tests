// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1997
// Based on https://github.com/aionhw/xezim-core/issues/493


/*
:name: deferred_outside_procedure
:description: a deferred assertion outside procedural code is checked whenever its operands change
:tags: 16.4.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a = 0, b = 0;
  int fails = 0;
  function void fail(); fails++; endfunction

  assert #0 (a === b) else fail();

  initial begin
    #10 a = 1;        // fails
    #10 b = 1;
    #10 a = 0;        // no failure, b follows in the same time step
    #0 b = 0;
    #10 b = 1;        // fails
    #10 a = 1;
  end

  initial begin
    #65;
    $display(":assert: (%0d == 2)", fails);
    $finish;
  end
endmodule
