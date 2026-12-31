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
:name: let_sampled
:description: let construct with sampled value functions
:tags: 11.12
*/
module top(input logic clock, a);
  let p1(x) = $past(x);
  let p2(x) = $past(x,,,@(posedge clock));
  let s(x) = $sampled(x);

  always_comb begin
    a1: assert (p2(a));
    a2: assert (s(a));
  end
  a3: assert property (@(posedge clock) p1(a));
endmodule
