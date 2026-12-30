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
:name: cross_bins
:description: cross bins selected with logical operators
:tags: 19.6.1
:unsynthesizable: 1
*/
module top;
  logic clk;
  bit [7:0] v_a, v_b;

  covergroup cg @(posedge clk);
    a: coverpoint v_a {
      bins a1 = { [0:63] };
      bins a2 = { [64:127] };
      bins a3 = { [128:191] };
      bins a4 = { [192:255] };
    }
    b: coverpoint v_b {
      bins b1 = { 0 };
      bins b2 = { [1:84] };
      bins b3 = { [85:169] };
      bins b4 = { [170:255] };
    }
    c: cross a, b {
      bins c1 = !binsof(a) intersect { [100:200] };
      bins c2 = binsof(a.a2) || binsof(b.b2);
      bins c3 = binsof(a.a1) && binsof(b.b4);
    }
  endgroup

  cg cg_inst = new;
endmodule
