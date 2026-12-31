// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/126
// Based on https://github.com/aionhw/xezim/issues/135


/*
:name: class_static_property_owner
:description: a static array is shared with subclasses but not with a class that has one of the same name
:tags: 8.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class a_cls;
    static int s[2];
  endclass

  class b_cls;
    static int s[2];
  endclass

  class a_sub extends a_cls;
  endclass

  a_cls a0, a1;

  initial begin
    a0 = new;
    a1 = new;
    a0.s[0] = 11;
    b_cls::s[0] = 99;
    a_sub::s[1] = 22;
    $display(":assert: (%0d == 11)", a1.s[0]);
    $display(":assert: (%0d == 22)", a_cls::s[1]);
    $display(":assert: (%0d == 99)", b_cls::s[0]);
    $display(":assert: (%0d == 0)", b_cls::s[1]);
    $display(":assert: (%0d == 2)", $size(a_cls::s));
  end
endmodule
