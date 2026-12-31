// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1713


/*
:name: class_interface_inherited_nonvirtual_method
:description: an inherited non-virtual method does not implement an interface class method
:should_fail_because: the inherited method is not virtual, so the interface class method has no implementation
:tags: 8.26.2
:unsynthesizable: 1
*/
module top;
  interface class ifc;
    pure virtual function int f();
  endclass

  class base;
    function int f();
      return 1;
    endfunction
  endclass

  class derived extends base implements ifc;
  endclass

  derived d;

  initial d = new;
endmodule
