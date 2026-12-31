// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: missing_argument_invalid
:description: an argument without a default cannot be left out of a call
:should_fail_because: argument b has no default value and is missing in the call
:tags: 13.5.3
:type: elaboration
*/
module top;
  function automatic int add(int a, int b);
    return a + b;
  endfunction

  initial $display("%0d", add(1));
endmodule
