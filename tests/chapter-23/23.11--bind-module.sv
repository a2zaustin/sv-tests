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
:name: bind_module
:description: bind to all instances of a module
:tags: 23.11
*/
module baz(input q);
endmodule

module n;
  wire b;
endmodule

module top;
  n n1();
  n n2();
  bind n baz bz(.q(b));
endmodule
