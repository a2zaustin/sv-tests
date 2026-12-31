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
:name: dpi_open_array_mixed
:description: DPI import with sized and unsized dimensions
:tags: 35.5.6.1
:unsynthesizable: 1
*/
module top;
  import "DPI-C" function void f1(input logic [] a[][3][]);
  import "DPI-C" function void f2(output logic [] a[][3][]);

  logic [2:0] b[2][1:-1][4];
  initial begin
    f1(b);
    f2(b);
  end
endmodule
