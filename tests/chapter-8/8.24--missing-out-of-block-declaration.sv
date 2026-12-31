// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1713
// Based on https://github.com/aionhw/xezim-core/issues/577


/*
:name: class_missing_out_of_block_declaration
:description: an extern method without an out-of-block declaration
:should_fail_because: an extern method prototype has no out-of-block declaration
:tags: 8.24
:unsynthesizable: 1
*/
module top;
  class c;
    extern function int f(int a);
  endclass

  c h;
  int r;

  initial begin
    h = new;
    r = h.f(1);
  end
endmodule
