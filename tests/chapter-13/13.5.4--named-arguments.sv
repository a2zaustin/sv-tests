// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_named.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: named_arguments
:description: arguments can be bound by name, in any order and mixed with positional ones
:tags: 13.5.4
:type: simulation elaboration parsing
*/
module top;
  function automatic int f(int j = 1, int s = 0);
    return j * 100 + s;
  endfunction

  initial begin
    $display(":assert: (%0d == 205)", f(.s(5), .j(2)));
    $display(":assert: (%0d == 105)", f(.s(5)));
    $display(":assert: (%0d == 203)", f(2, .s(3)));
    $display(":assert: (%0d == 107)", f(.j(), .s(7)));
  end
endmodule
