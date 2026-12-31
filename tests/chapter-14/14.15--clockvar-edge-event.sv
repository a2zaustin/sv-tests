// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2744


/*
:name: clockvar_edge_event
:description: edge event control on an input clockvar waits for an edge of the sampled value
:tags: 14.15
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic x = 0;
	int tn = -1;
	int tp = -1;

	// posedges at 5, 15, 25, 35, 45, 55, 65
	initial repeat (14) #5 clk = ~clk;

	clocking cb @(posedge clk);
		input x;
	endclocking

	initial begin
		#12 x = 1;  // sampled at 15
		#20 x = 0;  // sampled at 35
		#20 x = 1;  // sampled at 55
	end

	initial begin
		#7;
		@(negedge cb.x) tn = $time;
		@(posedge cb.x) tp = $time;
	end

	initial begin
		#80;
		$display(":assert: (%0d == 35)", tn);
		$display(":assert: (%0d == 55)", tp);
	end
endmodule
