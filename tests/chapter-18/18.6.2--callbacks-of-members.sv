// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_randomize_prepost_nested.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: random_18_6_2_callbacks_of_members
:description: pre_randomize() and post_randomize() of the object and its random members
:tags: 18.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class inner;
  rand bit [3:0] v;
  int pre, post;
  function void pre_randomize();
    pre++;
  endfunction
  function void post_randomize();
    post++;
  endfunction
endclass

class base;
  int base_pre, base_post;
  function void pre_randomize();
    base_pre++;
  endfunction
  function void post_randomize();
    base_post++;
  endfunction
endclass

class outer extends base;
  rand inner i = new;
  inner state = new;
  int outer_post;
  // overrides the inherited method without calling it
  function void post_randomize();
    outer_post++;
  endfunction
endclass

module top;
  outer o = new;
  base b;
  int ok;

  initial begin
    b = o;
    ok = b.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 1)", o.base_pre);
    $display(":assert: (%0d == 0)", o.base_post);
    $display(":assert: (%0d == 1)", o.outer_post);
    $display(":assert: (%0d == 1)", o.i.pre);
    $display(":assert: (%0d == 1)", o.i.post);
    // not declared rand
    $display(":assert: (%0d == 0)", o.state.pre);
    $display(":assert: (%0d == 0)", o.state.post);
  end
endmodule
