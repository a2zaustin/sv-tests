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
:name: checker_covergroup_sample_args
:description: checker covergroup with an overridden sample method
:tags: 17.6
:unsynthesizable: 1
*/
checker op_test (logic clk, vld_1, vld_2, logic [3:0] opcode);
  bit [3:0] opcode_d1;

  always_ff @(posedge clk) opcode_d1 <= opcode;

  covergroup cg_op with function sample(bit [3:0] opcode_d1);
    cp_op : coverpoint opcode_d1;
  endgroup : cg_op
  cg_op cg_op_1 = new();

  sequence op_accept;
    @(posedge clk) vld_1 ##1 (vld_2, cg_op_1.sample(opcode_d1));
  endsequence
  cover property (op_accept);
endchecker

module top;
  logic clk, vld_1, vld_2;
  logic [3:0] opcode;
  op_test check(clk, vld_1, vld_2, opcode);
endmodule
