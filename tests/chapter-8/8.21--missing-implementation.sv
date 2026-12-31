// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712


/*
:name: class_missing_pure_virtual_implementation
:description: a non-abstract class that inherits a pure virtual method without implementing it
:should_fail_because: a non-abstract class shall implement all inherited pure virtual methods
:tags: 8.21
:unsynthesizable: 1
*/
module top;
  virtual class base;
    pure virtual function int f();
    pure virtual function int g();
  endclass

  class derived extends base;
    virtual function int f();
      return 1;
    endfunction
  endclass

  derived d;

  initial d = new;
endmodule
