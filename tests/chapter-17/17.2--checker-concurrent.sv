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
:name: checker_concurrent
:description: checker with concurrent assertions
:tags: 17.2
:unsynthesizable: 1
*/
checker my_check1 (logic test_sig, event clock);
  default clocking @clock; endclocking
  property p(logic sig);
    sig;
  endproperty
  a1: assert property (p(test_sig));
  c1: cover property (!test_sig ##1 test_sig);
endchecker : my_check1

module top;
  logic clk, sig;
  my_check1 check(sig, posedge clk);
endmodule
