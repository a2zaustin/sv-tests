// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/782


/*
:name: class_local_in_inline_constraint
:description: a local property named in an in-line constraint outside the class
:should_fail_because: a local property is not accessible outside the methods of its class
:tags: 8.18
:unsynthesizable: 1
*/
module top;
  class c;
    local rand int hidden;
    rand int open;
  endclass

  c h;
  int ok;

  initial begin
    h = new;
    ok = h.randomize() with { hidden == 3; };
  end
endmodule
