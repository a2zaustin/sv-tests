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
:name: checker_instance_static
:description: static checker instantiation
:tags: 17.3
:unsynthesizable: 1
*/
checker mutex (logic [31:0] sig, event clock, output bit failure);
  assert property (@clock $onehot0(sig))
    failure = 1'b0; else failure = 1'b1;
endchecker : mutex

module top(input wire [31:0] bus, input logic clk);
  logic res, scan;
  mutex check_bus(bus, posedge clk, res);
  always @(posedge clk) scan <= res;
endmodule
