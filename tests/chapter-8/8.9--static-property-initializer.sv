// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/632


/*
:name: class_static_property_initializer
:description: a static property initializer runs once, whether or not objects are created
:tags: 8.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class singleton;
    static int made;
    static singleton inst = new();
    int id = 5;

    function new();
      made++;
    endfunction
  endclass

  class user;
    singleton s = singleton::inst;
  endclass

  int made_before;
  user u0, u1;

  initial begin
    made_before = singleton::made;
    u0 = new;
    u1 = new;
    $display(":assert: (%0d == 1)", made_before);
    $display(":assert: (%0d == 1)", singleton::made);
    $display(":assert: (%0d == 1)", u0.s != null);
    $display(":assert: (%0d == 1)", u0.s == u1.s);
    $display(":assert: (%0d == 5)", singleton::inst.id);
  end
endmodule
