// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CoverTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: covergroup_args
:description: covergroup with input, ref and default arguments
:tags: 19.3
:unsynthesizable: 1
*/
module top;
  int foo;

  covergroup cg(input int a, ref int b = foo, input int c = 1);
    coverpoint b { bins low = { [a:c] }; }
  endgroup

  cg c1 = new(0);
  cg c2 = new(3, foo, 52);
endmodule
