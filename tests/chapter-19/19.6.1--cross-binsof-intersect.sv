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
:name: cross_binsof_intersect
:description: cross bins selected with binsof and intersect
:tags: 19.6.1
:unsynthesizable: 1
*/
module top;
  int i, j;

  covergroup ct;
    coverpoint i { bins i[] = { [0:1] }; }
    coverpoint j { bins j[] = { [0:1] }; }
    x1: cross i, j;
    x2: cross i, j {
      bins i_zero = binsof(i) intersect { 0 };
    }
  endgroup

  ct ct_inst = new;
endmodule
