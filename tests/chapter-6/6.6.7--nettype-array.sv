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
:name: nettype_array
:description: user-defined nettype of an array
:tags: 6.6.7
:unsynthesizable: 1
*/
module top;
  typedef real TR[5];
  nettype TR wTR;
  wTR net1;
endmodule
