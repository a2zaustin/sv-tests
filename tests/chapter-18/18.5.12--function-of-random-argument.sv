// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2168


/*
:name: random_18_5_12_function_of_random_argument
:description: the result of a function of a random variable bounds other random variables
:tags: 18.5.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
  rand int hi, m0, m1, m2, k;
  function automatic int same(int v);
    return v;
  endfunction
  function automatic int seven();
    return 7;
  endfunction
  constraint c { hi == 3; m2 <= same(hi); m1 < m2; m0 < m1; m0 > 0; }
  constraint c_k { k == seven(); }
endclass

module top;
  item o = new;
  int ok;

  initial begin
    ok = o.randomize();
    $display(":assert: (%0d == 1)", ok);
    $display(":assert: (%0d == 1)", o.m0);
    $display(":assert: (%0d == 2)", o.m1);
    $display(":assert: (%0d == 3)", o.m2);
    $display(":assert: (%0d == 7)", o.k);
  end
endmodule
