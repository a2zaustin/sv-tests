// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/MemberTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: let_default_arg
:description: let construct with a default argument value
:tags: 11.12
*/
module top(input logic clk, p, q, r, b);
  let eq(x, y = b) = x == y;

  a1: assert property (@(posedge clk) eq(p, q));
  always_comb begin
    a2: assert (eq(r)); // use default for y
  end
endmodule
