// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_pp_recursedef_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: define_recursive
:description: a macro whose expansion contains a usage of itself
:should_fail_because: the expansion of a macro shall not contain another usage of the same macro
:tags: 22.5.1
:type: preprocessing parsing
*/
`define RECURSE `RECURSE

module top;
  int a;
  initial a = `RECURSE;
endmodule
