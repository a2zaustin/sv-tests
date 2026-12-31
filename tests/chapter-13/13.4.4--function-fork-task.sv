// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/479
// Based on https://github.com/aionhw/xezim/issues/1340


/*
:name: function_fork_task
:description: a function can start a task with delays in fork-join_none and returns at once
:tags: 13.4.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int n, early, late, returned;

  task automatic set_later(int v);
    #3 n = v;
  endtask

  function automatic void start(int v);
    fork
      set_later(v);
    join_none
  endfunction

  initial begin
    start(7);
    returned = $time;
    #2 early = n;
    #2 late = n;
    $display(":assert: (%0d == 0)", returned);
    $display(":assert: (%0d == 0)", early);
    $display(":assert: (%0d == 7)", late);
  end
endmodule
