// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1351
// Based on https://github.com/aionhw/xezim-core/issues/685


/*
:name: class_new_as_argument
:description: a constructor call as the argument of a method
:should_fail_because: new is not an expression, it can only follow an assignment or a declaration
:tags: 8.7
:unsynthesizable: 1
*/
module top;
  class item;
    int v;

    function new(int v);
      this.v = v;
    endfunction
  endclass

  item q[$];

  initial q.push_back(new(3));
endmodule
