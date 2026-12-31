// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/824


/*
:name: drive_between_events
:description: synchronous drive executed between clocking events takes effect at the next event plus the output skew
:tags: 14.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic q = 0;
	int tq = -1;

	// posedges at 5, 15, 25
	initial repeat (6) #5 clk = ~clk;

	clocking cb @(posedge clk);
		output #2 q;
	endclocking

	always @(q) tq = $time;

	initial begin
		@(cb);
		#1 cb.q <= 1'b1;
	end

	initial begin
		#40;
		$display(":assert: (%0d == 17)", tq);
		$display(":assert: ('%b' == '1')", q);
	end
endmodule
