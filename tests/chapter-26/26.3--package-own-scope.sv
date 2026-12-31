// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2417
// Based on https://github.com/aionhw/xezim/issues/2539


/*
:name: package_function_own_scope
:description: names in a package function refer to the package, not to the importing module
:tags: 26.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  int lim = 5;

  function automatic int helper(int a);
    return a + 100;
  endfunction

  function automatic int f(int a);
    return helper(a) + lim;
  endfunction
endpackage

module top;
  import p::f;

  int lim = 1000;

  function automatic int helper(int a);
    return -a;
  endfunction

  initial begin
    $display(":assert: (%0d == 106)", f(1));
    $display(":assert: ((%0d == -1) and (%0d == 101))", helper(1), p::helper(1));
    p::lim = 6;
    $display(":assert: ((%0d == 107) and (%0d == 1000))", f(1), lim);
  end
endmodule
