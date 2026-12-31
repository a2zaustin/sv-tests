// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/MemberTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: nettype_struct
:description: user-defined nettype of a struct with a resolution function
:tags: 6.6.7
:unsynthesizable: 1
*/
module top;
  typedef struct {
    real field1;
    bit field2;
  } T;

  function automatic T Tsum (input T driver[]);
    Tsum.field1 = 0.0;
    Tsum.field2 = 1'b0;
    foreach (driver[i])
      Tsum.field1 += driver[i].field1;
  endfunction

  nettype T wT;             // unresolved
  nettype T wTsum with Tsum; // resolved by Tsum

  wT net1;
  wTsum net2;
endmodule
