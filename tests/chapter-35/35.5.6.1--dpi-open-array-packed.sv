// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/TypeTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: dpi_open_array_packed
:description: DPI import with a packed open array
:tags: 35.5.6.1
:unsynthesizable: 1
*/
module top;
  import "DPI-C" function void f1(input logic [] i);

  logic [3:0] a;
  logic [63:0] b;
  initial begin
    f1(a);
    f1(b);
  end
endmodule
