// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712
// Based on https://github.com/aionhw/xezim-core/issues/455


/*
:name: class_virtual_override_argument_type
:description: a virtual method override with another argument type
:should_fail_because: the argument types of a virtual method override shall match the overridden method
:tags: 8.20
:unsynthesizable: 1
*/
module top;
  typedef int pair_t[2];

  class base;
    virtual function void f(int value);
    endfunction
  endclass

  class derived extends base;
    virtual function void f(pair_t value);
    endfunction
  endclass

  derived d;

  initial d = new;
endmodule
