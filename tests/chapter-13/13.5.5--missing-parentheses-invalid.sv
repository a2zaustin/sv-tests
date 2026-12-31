// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_no_parentheses_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: missing_parentheses_invalid
:description: a nonvoid function that is not a class method needs parentheses in a call
:should_fail_because: parentheses are optional only for tasks, void functions and class methods
:tags: 13.5.5
:type: elaboration
*/
module top;
  int a;

  function automatic int one();
    return 1;
  endfunction

  initial a = one;
endmodule
