// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712
// Based on https://github.com/aionhw/xezim/issues/2203


/*
:name: class_super_new_not_first
:description: super.new after another statement of the constructor
:should_fail_because: super.new is not the first statement in the constructor
:tags: 8.15
:unsynthesizable: 1
*/
module top;
  class base;
    int b;

    function new(int v);
      b = v;
    endfunction
  endclass

  class derived extends base;
    int d;

    function new();
      d = 1;
      super.new(2);
    endfunction
  endclass

  derived h;

  initial h = new;
endmodule
