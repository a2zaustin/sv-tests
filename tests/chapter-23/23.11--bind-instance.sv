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
:name: bind_instance
:description: bind to specific instances
:tags: 23.11
*/
module Child;
endmodule

module Sub;
  parameter P = 0;
endmodule

module top;
  Child child1();
  Child child2();
  bind top.child1 Sub #(1) inst();
  bind top.child2 Sub #(2) inst();
endmodule
