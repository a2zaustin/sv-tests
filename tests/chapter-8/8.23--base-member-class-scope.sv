// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1570
// Based on https://github.com/aionhw/xezim/issues/1739


/*
:name: class_base_member_class_scope
:description: base_class::member in a derived class names the member of the current object
:tags: 8.23
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class storage;
    int depth;

    function new(int d);
      depth = d;
    endfunction

    virtual function int level();
      return depth + 1;
    endfunction
  endclass

  class bank extends storage;
    int depth;

    function new(int d);
      super.new(d);
      depth = d * 2;
    endfunction

    virtual function int level();
      return depth + 2;
    endfunction
  endclass

  class rom extends bank;
    function new(int d);
      super.new(d);
    endfunction

    virtual function int level();
      return 0;
    endfunction

    function int storage_depth();
      return storage::depth;
    endfunction

    function int bank_depth();
      return bank::depth;
    endfunction

    function int storage_level();
      return storage::level();
    endfunction

    function int bank_level();
      return bank::level();
    endfunction
  endclass

  rom a, b;

  initial begin
    a = new(10);
    b = new(50);
    $display(":assert: (%0d == 10)", a.storage_depth());
    $display(":assert: (%0d == 20)", a.bank_depth());
    $display(":assert: (%0d == 11)", a.storage_level());
    $display(":assert: (%0d == 22)", a.bank_level());
    $display(":assert: (%0d == 50)", b.storage_depth());
    $display(":assert: (%0d == 51)", b.storage_level());
  end
endmodule
