// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_clocking_drive_cycle.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: drive_cycle_delay
:description: synchronous drive with a cycle delay does not block and evaluates its expression immediately
:tags: 14.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic [3:0] q = 0;
	logic [3:0] v;
	int tq = -1;
	int tafter = -1;

	// posedges at 5, 15, 25, 35
	initial repeat (8) #5 clk = ~clk;

	clocking cb @(posedge clk);
		output #1 q;
	endclocking

	always @(q) tq = $time;

	initial begin
		v = 4'h3;
		@(cb);
		cb.q <= ##2 v;
		tafter = $time;
		v = 4'h7;
	end

	initial begin
		#50;
		$display(":assert: (%0d == 5)", tafter);
		$display(":assert: (%0d == 26)", tq);
		$display(":assert: ('%h' == '3')", q);
	end
endmodule
