// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1032


/*
:name: clocking_output_edge_skew
:description: output skew given as an edge drives the signal on that edge
:tags: 14.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic q = 0;
	logic r = 0;
	int tq = -1;
	int tr = -1;

	// posedges at 5, 15; negedges at 10, 20
	initial repeat (4) #5 clk = ~clk;

	clocking cb @(posedge clk);
		default output negedge;
		output q;
		output #2 r;
	endclocking

	always @(q) tq = $time;
	always @(r) tr = $time;

	initial begin
		@(cb);
		cb.q <= 1'b1;
		cb.r <= 1'b1;
	end

	initial begin
		#30;
		$display(":assert: (%0d == 10)", tq);
		$display(":assert: (%0d == 7)", tr);
	end
endmodule
