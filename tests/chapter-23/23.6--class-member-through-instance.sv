// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/497


/*
:name: d_class_member_through_instance
:description: a hierarchical path through an instance to the members of a class object
:tags: 23.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  int n = 42;

  function int get();
    return n + 1;
  endfunction
endclass

module sub;
  item obj = new;
endmodule

module top;
  sub u();
  item h;
  // same name as the class property
  int n = 1;
  int before_write;

  initial begin
    #1;
    before_write = u.obj.n;
    u.obj.n = 7;
    h = top.u.obj;
    $display(":assert: (%0d == 42)", before_write);
    $display(":assert: (%0d == 7)", h.n);
    $display(":assert: (%0d == 8)", u.obj.get());
    $display(":assert: (%0d == 1)", n);
  end
endmodule
