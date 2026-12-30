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
:name: covergroup_sample_override
:description: covergroup with an overridden sample method
:tags: 19.8.1
:unsynthesizable: 1
*/
module top;
  covergroup p_cg with function sample(bit a, int x);
    coverpoint x;
    cross x, a;
  endgroup : p_cg

  p_cg cg1 = new;

  logic clk;
  bit a;
  int b, c;

  property p1;
    int x;
    @(posedge clk) (a, x = b) ##1 (c > 0, cg1.sample(a, x));
  endproperty : p1

  c1: cover property (p1);

  function automatic void f(int j);
    bit d;
    cg1.sample(d, j);
  endfunction
endmodule
