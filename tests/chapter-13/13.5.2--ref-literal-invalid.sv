// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_refio_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: ref_literal_invalid
:description: a literal cannot be passed to a ref argument
:should_fail_because: the actual of a ref argument has to be a variable
:tags: 13.5.2
:type: elaboration
*/
module top;
  function automatic void bump(ref int a);
    a = a + 1;
  endfunction

  initial bump(42);
endmodule
