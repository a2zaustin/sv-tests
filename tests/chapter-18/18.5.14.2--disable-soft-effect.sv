// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/726


/*
:name: random_18_5_14_2_disable_soft_effect
:description: disable soft discards the soft constraints on its variable and no others
:tags: 18.5.14.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int x, y;
  constraint range { x inside {[0:10]}; y inside {[0:10]}; x + y == 10; }
  // without the disable, the later soft constraint would give x == 3, y == 7
  constraint c1 { soft y == 8; }
  constraint c2 { soft x == 3; }
  constraint c3 { disable soft x; }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 8)", o.y);
    $display(":assert: (%0d == 2)", o.x);
  end
endmodule
