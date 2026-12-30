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
:name: cross_bin_set
:description: cross bins given as a set of value tuples
:tags: 19.6.1.4
:unsynthesizable: 1
*/
module top;
  int a;
  logic [7:0] b;

  covergroup cg;
    coverpoint a { bins x[] = { [0:10] }; }
    coverpoint b { bins y[] = { [0:20] }; }

    aXb: cross a, b {
      bins one = '{ '{1,2}, '{3,4}, '{5,6} };
    }
  endgroup

  cg cg_inst = new;
endmodule
