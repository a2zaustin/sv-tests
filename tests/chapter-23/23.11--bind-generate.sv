// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/HierarchyTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: bind_generate
:description: bind an interface to instances in a generate loop
:tags: 23.11
*/
module leaf;
endmodule

module dut;
  for (genvar i = 0; i < 16; i++) begin : gen
    leaf u();
  end
endmodule

interface tb;
  wire w;
endinterface

module top;
  dut d();
  for (genvar i = 0; i < 16; i++) begin
    bind d.gen[i].u tb t();
  end

  assign d.gen[2].u.t.w = 1;
endmodule
