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
:name: nettype_alias
:description: user-defined nettype declared as another name for a nettype
:tags: 6.6.7
:unsynthesizable: 1
*/
module top;
  nettype real wReal;
  nettype wReal nettypeid2;
  nettypeid2 net1;
endmodule
