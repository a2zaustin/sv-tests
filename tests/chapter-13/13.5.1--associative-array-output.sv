// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/277


/*
:name: associative_array_output
:description: an associative array can be returned through an output argument of a method
:tags: 13.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class C;
    function void fill(output int m [string]);
      m["one"] = 1;
      m["two"] = 2;
    endfunction
  endclass

  C c = new;
  int m [string];

  initial begin
    m["old"] = 5;
    c.fill(m);
    $display(":assert: (%0d == 2)", m.num());
    $display(":assert: (%0d == 0)", m.exists("old"));
    $display(":assert: (%0d == 2)", m["two"]);
  end
endmodule
