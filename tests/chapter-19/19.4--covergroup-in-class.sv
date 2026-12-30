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
:name: covergroup_in_class
:description: covergroup embedded in a class
:tags: 19.4
:unsynthesizable: 1
*/
class xyz;
  bit [3:0] m_x;
  local int m_y;
  protected bit m_z;

  covergroup cov1 @m_z;
    coverpoint m_x;
    coverpoint m_y;
  endgroup

  function new();
    cov1 = new;
  endfunction
endclass

module top;
  xyz obj = new;
endmodule
