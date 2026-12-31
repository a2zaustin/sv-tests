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
:name: class_nested_class_access
:description: a nested class can use the local and static members of its outer class
:tags: 8.23
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class outer;
    local int hidden = 1;
    static int shared = 2;
    local static int hidden_shared = 3;

    class inner;
      function int sum(outer h);
        h.hidden = h.hidden + 10;
        shared = shared + 20;
        return h.hidden + shared + hidden_shared;
      endfunction
    endclass
  endclass

  outer o;
  outer::inner i;
  int s;

  initial begin
    o = new;
    i = new;
    s = i.sum(o);
    // 11 + 22 + 3
    $display(":assert: (%0d == 36)", s);
    $display(":assert: (%0d == 22)", outer::shared);
  end
endmodule
