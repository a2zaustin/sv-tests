// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c18_inh.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: random_18_5_2_override_by_name
:description: a derived constraint replaces the inherited one of the same name, also through a base handle
:tags: 18.5.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class base;
  rand int x, y;
  constraint c { x == 1; }
  constraint d { y == 7; }
endclass

class derived extends base;
  constraint c { x == 2; }
endclass

module top;
  derived o = new;
  base b;
  int ok;

  initial begin
    b = o;
    ok = b.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 2)", b.x);
    $display(":assert: (%0d == 7)", b.y);
  end
endmodule
