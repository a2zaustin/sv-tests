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
:name: checker_default_args
:description: checker with default and initial argument values
:tags: 17.2
:unsynthesizable: 1
*/
checker my_check4 (input logic in,
                   en = 1'b1, // default value
                   event clock,
                   output int ctr = 0); // initial value
  default clocking @clock; endclocking
  always_ff @clock
    if (en && in) ctr <= ctr + 1;
  a1: assert property (ctr < 5);
endchecker : my_check4

module top;
  logic clk, in;
  int ctr;
  my_check4 check(.in(in), .clock(posedge clk), .ctr(ctr));
endmodule
