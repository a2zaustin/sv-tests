// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/449


/*
:name: ref_static_task_invalid
:description: a static task cannot have ref arguments
:should_fail_because: ref arguments are illegal in a subroutine with static lifetime
:tags: 13.5.2
:type: elaboration
*/
module top;
  int x;

  task static set(ref int a);
    a = 1;
  endtask

  initial set(x);
endmodule
