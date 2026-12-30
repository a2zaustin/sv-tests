// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/HierarchyTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: bind_target_scope
:description: bind with parameters and ports resolved in the target scope
:tags: 23.11
*/
module foo #(parameter int bar = 0) (input a);
  if (bar != 94) $error("parameter was not resolved in the target scope");
endmodule

module n #(parameter int f = 0);
  logic thing;
endmodule

module top;
  localparam int f = 1;
  n #(47) n1();
  bind top.n1 foo #(f * 2) foo1(thing), foo2(thing);
endmodule
