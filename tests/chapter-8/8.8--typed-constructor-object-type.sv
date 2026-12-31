// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1051


/*
:name: class_typed_constructor_object_type
:description: the class scope of a typed constructor call sets the type of the new object
:tags: 8.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package pkg;
  class base;
    int id;

    function new(int id = 1);
      this.id = id;
    endfunction

    virtual function int kind();
      return 1;
    endfunction
  endclass

  class derived extends base;
    function new(int id = 2);
      super.new(id);
    endfunction

    virtual function int kind();
      return 2;
    endfunction
  endclass
endpackage

module top;
  import pkg::*;

  class maker #(type T = base);
    static function base make();
      make = T::new(30);
    endfunction
  endclass

  base a, b, c, d;

  initial begin
    a = derived::new(10);
    b = derived::new;
    c = pkg::derived::new(20);
    d = maker#(derived)::make();
    $display(":assert: (%0d == 2 and %0d == 10)", a.kind(), a.id);
    $display(":assert: (%0d == 2 and %0d == 2)", b.kind(), b.id);
    $display(":assert: (%0d == 2 and %0d == 20)", c.kind(), c.id);
    $display(":assert: (%0d == 2 and %0d == 30)", d.kind(), d.id);
  end
endmodule
