// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712
// Based on https://github.com/aionhw/xezim-core/issues/610


/*
:name: class_virtual_override_rules
:description: an override is virtual without the keyword and may return a class derived from the original type
:tags: 8.20
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class base;
    virtual function base make();
      base b = new;
      return b;
    endfunction

    virtual function int kind();
      return 1;
    endfunction
  endclass

  class mid extends base;
    function mid make();
      mid m = new;
      return m;
    endfunction

    function int kind();
      return 2;
    endfunction
  endclass

  class leaf extends mid;
    function int kind();
      return 3;
    endfunction
  endclass

  base b, made;
  mid m;
  leaf l;

  initial begin
    l = new;
    b = l;
    m = l;
    made = b.make();
    $display(":assert: (%0d == 3)", b.kind());
    $display(":assert: (%0d == 3)", m.kind());
    $display(":assert: (%0d == 2)", made.kind());
  end
endmodule
