// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_clocking_bad4.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: clocking_input_write_fail
:description: synchronous drive of an input clockvar
:should_fail_because: it is illegal to write to a clockvar whose direction is input
:tags: 14.3
:unsynthesizable: 1
*/
module top(input clk);
	logic a;

	clocking cb @(posedge clk);
		input a;
	endclocking

	initial begin
		@(cb);
		cb.a <= 1'b1;
	end
endmodule
