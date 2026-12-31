// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1711


/*
:name: class_shallow_copy_covergroup
:description: the handle of an embedded covergroup is null in a shallow copy
:tags: 8.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class c;
    int x;

    covergroup cg;
      coverpoint x;
    endgroup

    function new();
      cg = new;
    endfunction
  endclass

  c a, b;

  initial begin
    a = new;
    a.x = 3;
    b = new a;
    $display(":assert: (%0d == 1)", a.cg != null);
    $display(":assert: (%0d == 1)", b.cg == null);
    $display(":assert: (%0d == 3)", b.x);
  end
endmodule
