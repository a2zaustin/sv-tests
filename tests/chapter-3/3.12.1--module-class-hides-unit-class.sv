// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/887


/*
:name: module_class_hides_unit_class
:description: a class declared in a module hides the compilation-unit class of the same name inside that module only
:tags: 3.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class base;
  function int id();
    return 1;
  endfunction
endclass

class unit_user;
  function int id();
    base b;
    b = new;
    return b.id();
  endfunction
endclass

module top;
  class base;
    function int id();
      return 2;
    endfunction
  endclass

  class derived extends base;
  endclass

  base b;
  derived d;
  unit_user u;
  $unit::base ub;

  initial begin
    b = new;
    d = new;
    u = new;
    ub = new;
    $display(":assert: (%0d == 2)", b.id());
    $display(":assert: (%0d == 2)", d.id());
    $display(":assert: (%0d == 1)", u.id());
    $display(":assert: (%0d == 1)", ub.id());
  end
endmodule
