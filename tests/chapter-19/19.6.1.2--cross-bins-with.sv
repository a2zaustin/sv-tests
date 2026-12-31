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
:name: cross_bins_with
:description: cross bins filtered with covergroup expressions
:tags: 19.6.1.2
:unsynthesizable: 1
*/
module top;
  logic [0:7] a, b;
  parameter [0:7] mask = 127;

  covergroup cg;
    coverpoint a {
      bins low[] = { [0:127] };
      bins high = { [128:255] };
    }

    coverpoint b {
      bins two[] = b with (item % 2 == 0);
      bins three[] = b with (item % 3 == 0);
    }

    X: cross a, b {
      bins apple = X with (a + b < 257) matches 127;
      bins cherry = (binsof(b) intersect { [0:50] }
                    && binsof(a.low) intersect { [0:50] }) with (a == b);
      bins plum = binsof(b.two) with (b > 12)
                  || binsof(a.low) with (a & b & mask);
    }
  endgroup

  cg cg_inst = new;
endmodule
