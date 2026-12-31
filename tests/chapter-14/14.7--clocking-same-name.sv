// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2748


/*
:name: clocking_same_name
:description: clocking blocks of the same name in two modules keep their own output skews
:tags: 14.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic clk);
	logic q = 0;
	int t = -1;

	clocking cb @(posedge clk);
		output #1 q;
	endclocking

	always @(q) t = $time;
	initial @(cb) cb.q <= 1'b1;
endmodule

module top;
	logic clk = 0;
	logic q = 0;
	int t = -1;

	// posedge at 5
	initial repeat (2) #5 clk = ~clk;

	sub u (.clk(clk));

	clocking cb @(posedge clk);
		output #3 q;
	endclocking

	always @(q) t = $time;
	initial @(cb) cb.q <= 1'b1;

	initial begin
		#20;
		$display(":assert: (%0d == 8)", t);
		$display(":assert: (%0d == 6)", u.t);
	end
endmodule
