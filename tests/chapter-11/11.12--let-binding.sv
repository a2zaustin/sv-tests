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
:name: let_binding
:description: let body bound in its declarative context
:tags: 11.12
*/
module top;
  logic x = 1'b1;
  logic a, b;
  let y = x;

  always_comb begin
    // y binds to preceding definition of x
    // in the declarative context of let
    automatic bit x = 1'b0;
    b = a | y;
  end
endmodule
