// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/233


/*
:name: optional_parentheses
:description: tasks, void functions and class methods can be called without parentheses
:tags: 13.5.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int ticks, bumps, value;

  class C;
    int n = 42;
    function int get();
      return n;
    endfunction
  endclass

  C c = new;

  task automatic tick;
    ticks++;
  endtask

  function automatic void bump(int by = 3);
    bumps += by;
  endfunction

  initial begin
    tick;
    bump;
    value = c.get;
    $display(":assert: (%0d == 1)", ticks);
    $display(":assert: (%0d == 3)", bumps);
    $display(":assert: (%0d == 42)", value);
  end
endmodule
