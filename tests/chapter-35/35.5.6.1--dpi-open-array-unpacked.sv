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
:name: dpi_open_array_unpacked
:description: DPI import with an unpacked open array
:tags: 35.5.6.1
:unsynthesizable: 1
*/
module top;
  import "DPI-C" function void f1(input int a[]);
  import "DPI-C" function void f2(inout int a[]);

  int fixed[4];
  int dynamic[] = new[3];
  initial begin
    f1(fixed);
    f1(dynamic);
    f2(fixed);
    f2(dynamic);
  end
endmodule
