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
:name: checker_const_free_variables
:description: checker with a constant free variable
:tags: 17.7
:unsynthesizable: 1
*/
checker reason_about_one_bit(bit [63:0] data1, bit [63:0] data2,
                             event clock);
  rand const bit [5:0] idx;
  a1: assert property (@clock data1[idx] == data2[idx]);
endchecker : reason_about_one_bit

module top;
  bit clk;
  bit [63:0] data1, data2;
  reason_about_one_bit check(data1, data2, posedge clk);
endmodule
