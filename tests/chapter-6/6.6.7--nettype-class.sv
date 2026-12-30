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
:name: nettype_class
:description: user-defined nettypes using types and functions of a parameterized class
:tags: 6.6.7
:unsynthesizable: 1
*/
class Base #(parameter p = 1);
  typedef struct {
    real r;
    bit [p-1:0] data;
  } T;

  static function T Tsum (input T driver[]);
    Tsum.r = 0.0;
    Tsum.data = 0;
    foreach (driver[i])
      Tsum.data += driver[i].data;
    Tsum.r = $itor(Tsum.data);
  endfunction
endclass

typedef Base#(32) MyBaseT;
nettype MyBaseT::T narrowTsum with MyBaseT::Tsum;

typedef Base#(64) MyBaseType;
nettype MyBaseType::T wideTsum with MyBaseType::Tsum;

module top;
  narrowTsum net1; // data is 32 bits wide
  wideTsum net2; // data is 64 bits wide
endmodule
