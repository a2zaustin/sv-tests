// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_const_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: constant_function_variable_invalid
:description: a constant function cannot read a variable of the module
:should_fail_because: the constant function refers to a variable that is not local to it
:tags: 13.4.3
:type: elaboration
*/
module top;
  int offset = 4;

  function automatic int add_offset(input int a);
    return a + offset;
  endfunction

  localparam int W = add_offset(3);
endmodule
