// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1340


/*
:name: function_enables_task_invalid
:description: a function cannot enable a task, even one without timing controls
:should_fail_because: a function shall not enable tasks
:tags: 13.4
:type: elaboration
*/
module top;
  int x;

  task automatic set_x(int v);
    x = v;
  endtask

  function automatic int f(int v);
    set_x(v);
    return x;
  endfunction

  initial $display("%0d", f(3));
endmodule
