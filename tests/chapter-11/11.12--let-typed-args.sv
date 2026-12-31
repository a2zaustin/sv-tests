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
:name: let_typed_args
:description: let construct with typed arguments
:tags: 11.12
*/
module top(input logic clock, input logic [15:0] a, b, input logic c, d);
  typedef bit [15:0] bits;

  let ones_match(bits x, y) = x == y;
  let same(logic x, y) = x === y;

  always_comb a1: assert (ones_match(a, b));

  property toggles(bit x, y);
    same(x, y) |=> !same(x, y);
  endproperty

  a2: assert property (@(posedge clock) toggles(c, d));
endmodule
