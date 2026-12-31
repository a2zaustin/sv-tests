// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CheckerTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: checker_for_loop
:description: for loops in checker procedures
:tags: 17.5
:unsynthesizable: 1
*/
checker c(logic [1:0] a, event e);
  logic x[2];
  logic arr[2];
  always_comb for (int i = 0; i < 2; i++) x[i] = a[i];
  always_ff @e for (int i = 0, j = 1; i < 2; i++, j--) arr[i] <= x[j];
endchecker

module top;
  logic [1:0] a;
  logic clk;
  c check(a, posedge clk);
endmodule
