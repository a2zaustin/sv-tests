// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/575
// Based on https://github.com/aionhw/xezim/issues/2556


/*
:name: enum_class_scope_members
:description: members of an enum written in a property or parameter declaration are constants of the class
:tags: 6.19
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  parameter enum {PA = 3, PB} P = PA;
  enum {LOW = 5, HIGH} level = HIGH;
endclass

class derived extends item;
  function int low ();
    return LOW;
  endfunction
endclass

module top;
  item i = new;
  derived d = new;

  initial begin
    $display(":assert: (%0d == 6)", i.level);
    $display(":assert: (%0d == 6)", item::HIGH);
    $display(":assert: (%0d == 5)", d.low());
    $display(":assert: (%0d == 4)", item::PB);
  end
endmodule
