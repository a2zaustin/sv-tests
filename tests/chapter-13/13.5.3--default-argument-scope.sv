// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_defaults.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: default_argument_scope
:description: a default argument is evaluated at each call in the scope of the subroutine declaration
:tags: 13.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int base = 5;
  int first, second;

  function automatic int get(int x = base);
    return x;
  endfunction

  initial begin
    int base;
    base = 1;
    first = get();
    top.base = 8;
    second = get();
    $display(":assert: (%0d == 5)", first);
    $display(":assert: (%0d == 8)", second);
  end
endmodule
