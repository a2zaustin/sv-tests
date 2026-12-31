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
:name: checker_output
:description: checker with output arguments
:tags: 17.2
:unsynthesizable: 1
*/
checker my_check3 (logic a, b, event clock, output bit failure, undef);
  default clocking @clock; endclocking
  a1: assert property ($onehot0({a, b})) failure = 1'b0; else failure = 1'b1;
  a2: assert property (!$isunknown({a, b})) undef = 1'b0; else undef = 1'b1;
endchecker : my_check3

module top;
  logic clk, a, b;
  bit failure, undef;
  my_check3 check(a, b, posedge clk, failure, undef);
endmodule
