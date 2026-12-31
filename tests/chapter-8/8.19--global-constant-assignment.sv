// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712
// Based on https://github.com/aionhw/xezim-core/issues/695


/*
:name: class_global_constant_assignment
:description: assignment to a class constant that has an initial value
:should_fail_because: a global constant can only be assigned in its declaration
:tags: 8.19
:unsynthesizable: 1
*/
module top;
  class c;
    const int size = 10;
  endclass

  c h;

  initial begin
    h = new;
    h.size = 20;
  end
endmodule
