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
:name: bind_checker
:description: bind a checker to a module
:tags: 17.3 23.11
:unsynthesizable: 1
*/
checker c(logic q, event clock);
  a1: assert property (@clock q);
endchecker

module m;
  logic clk, sig;
endmodule

module top;
  m m1();
  bind m c c1(sig, posedge clk);
endmodule
