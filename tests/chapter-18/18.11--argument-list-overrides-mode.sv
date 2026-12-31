// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_randomize_inline_var_ctl.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: random_18_11_argument_list_overrides_mode
:description: the arguments of randomize() are the complete set of random variables of the call
:tags: 18.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int a, b;
  int s;
endclass

module top;
  item o = new;
  int ok;

  initial begin
    o.a = 5;
    o.b.rand_mode(0);
    ok = o.randomize(b, s) with { b == 7; s == 8; };
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 5)", o.a);
    $display(":assert: (%0d == 7)", o.b);
    $display(":assert: (%0d == 8)", o.s);
    // the modes themselves are not changed
    $display(":assert: (%0d == 1)", o.a.rand_mode());
    $display(":assert: (%0d == 0)", o.b.rand_mode());
  end
endmodule
