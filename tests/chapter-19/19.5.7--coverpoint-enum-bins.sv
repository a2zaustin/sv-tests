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
:name: coverpoint_enum_bins
:description: bin values cast to the enum type of the coverpoint
:tags: 19.5.7
:unsynthesizable: 1
*/
module top;
  typedef enum { RED, GREEN, BLUE } color_t;
  color_t c;

  covergroup cg;
    color_t c1: coverpoint c {
      bins b1 = { 1 };
      bins b2 = { RED, 2 };
      bins b3 = { [GREEN:$] };
      bins t1 = (RED => 1 => [0:2]);
    }
  endgroup

  cg cg_inst = new;
endmodule
