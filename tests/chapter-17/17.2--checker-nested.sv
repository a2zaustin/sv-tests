// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CheckerTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: checker_nested
:description: checkers declared in a module, inheriting or overriding its default clocking and disable
:tags: 17.2
:unsynthesizable: 1
*/
module top;
  logic clk1, clk2, rst1, rst2, sig;

  default clocking @(posedge clk1); endclocking
  default disable iff rst1;

  checker c1;
    // uses clk1 and rst1
    a1: assert property (sig);
  endchecker : c1

  checker c2;
    // uses clk2 and rst2
    default clocking @(posedge clk2); endclocking
    default disable iff rst2;
    a2: assert property (sig);
  endchecker : c2

  c1 check1();
  c2 check2();
endmodule
