// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/823
// Based on https://github.com/aionhw/xezim/issues/1241


/*
:name: clockvar_input_expression
:description: input clockvars bound to a part-select, a concatenation and a hierarchical signal
:tags: 14.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub;
	logic [3:0] s = 4'hc;
endmodule

module top;
	logic clk = 0;
	logic flag = 1;
	logic [7:0] bus = 8'h5a;
	logic [3:0] lo, inner;
	logic [4:0] hi;

	sub u ();

	// posedge at 5
	initial repeat (2) #5 clk = ~clk;

	clocking cb @(posedge clk);
		input c_lo = bus[3:0];
		input c_hi = {flag, bus[7:4]};
		input c_inner = u.s;
	endclocking

	initial begin
		@(cb);
		lo = cb.c_lo;
		hi = cb.c_hi;
		inner = cb.c_inner;
	end

	initial begin
		#20;
		$display(":assert: ('%h' == 'a')", lo);
		$display(":assert: ('%h' == '15')", hi);
		$display(":assert: ('%h' == 'c')", inner);
	end
endmodule
