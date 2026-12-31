// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_randomize_soft_cross_object.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: random_18_5_14_1_container_priority
:description: soft constraints of a container override those of the contained object
:tags: 18.5.14.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class child;
  rand int x, y;
  constraint c { soft x == 1; soft y == 1; }
endclass

class parent;
  rand child s = new;
  constraint c { soft s.x == 2; }
endclass

module top;
  parent o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 2)", o.s.x);
    $display(":assert: (%0d == 1)", o.s.y);
  end
endmodule
