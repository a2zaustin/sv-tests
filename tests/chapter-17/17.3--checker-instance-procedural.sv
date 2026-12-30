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
:name: checker_instance_procedural
:description: checker instantiation in procedural code
:tags: 17.3
:unsynthesizable: 1
*/
checker c1(event clk, logic [7:0] a, b);
  logic [7:0] sum;
  always_ff @(clk) begin
    sum <= a + 1'b1;
    p0: assert property (sum < 10);
  end
  p1: assert property (@clk sum < 10);
  p2: assert property (@clk a != b);
  p3: assert #0 ($onehot(a));
endchecker

module top(input logic clk, en, logic [7:0] in1, in_array [20:0]);
  always @(posedge clk) begin
    automatic logic [7:0] v1 = 0;
    if (en) begin
      // v1 is automatic, so current procedural value is used
      c1 check_inside(posedge clk, in1, v1);
    end
    for (int i = 0; i < 4; i++) begin
      v1 = v1 + 5;
      if (i != 2) begin
        // v1 is automatic, so current procedural value is used
        c1 check_loop(posedge clk, in1, in_array[v1]);
      end
    end
  end
endmodule
