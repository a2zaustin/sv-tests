// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1267
// Based on https://github.com/aionhw/xezim/issues/1548


/*
:name: last_drive_wins
:description: only the last of several synchronous drives that mature in one time step reaches the signal
:tags: 14.16.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic [3:0] q = 0;
	logic [3:0] q1;
	int n = 0;
	int n1 = -1;

	// posedges at 5, 15
	initial repeat (4) #5 clk = ~clk;

	clocking cb @(posedge clk);
		output #2 q;
	endclocking

	always @(q) n++;

	initial begin
		// both drives at the clocking event, they mature at 7
		@(cb);
		cb.q <= 4'h3;
		cb.q <= 4'ha;
		#4;
		q1 = q;
		n1 = n;
		// both drives between clocking events, they mature at 17
		cb.q <= 4'h1;
		#2 cb.q <= 4'h6;
	end

	initial begin
		#30;
		$display(":assert: ('%h' == 'a')", q1);
		$display(":assert: (%0d == 1)", n1);
		$display(":assert: ('%h' == '6')", q);
		$display(":assert: (%0d == 2)", n);
	end
endmodule
