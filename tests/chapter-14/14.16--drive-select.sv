// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/641
// Based on https://github.com/aionhw/xezim/issues/1968


/*
:name: drive_select
:description: synchronous drive of a bit, a structure member and an array element leaves the rest unchanged
:tags: 14.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	typedef struct packed {
		logic v;
		logic [3:0] d;
	} s_t;

	logic clk = 0;
	logic [3:0] vec = 4'b0001;
	s_t s = 5'h05;
	logic [3:0] arr [2] = '{4'h1, 4'h2};

	// posedge at 5
	initial repeat (2) #5 clk = ~clk;

	clocking cb @(posedge clk);
		output vec, s, arr;
	endclocking

	initial begin
		@(cb);
		cb.vec[2] <= 1'b1;
		cb.s.v <= 1'b1;
		cb.arr[1] <= 4'h9;
	end

	initial begin
		#20;
		$display(":assert: ('%b' == '0101')", vec);
		$display(":assert: ('%h' == '15')", s);
		$display(":assert: ('%h' == '1')", arr[0]);
		$display(":assert: ('%h' == '9')", arr[1]);
	end
endmodule
