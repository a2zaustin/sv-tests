// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2932


/*
:name: clocking_event_iff
:description: clocking event with an iff guard occurs only while the guard is true
:tags: 14.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic en = 0;
	int n = 0;
	int last = -1;

	// posedges at 5, 15, 25, 35, 45
	initial repeat (10) #5 clk = ~clk;

	initial begin
		#22 en = 1;
		#5 en = 0;
	end

	clocking cb @(posedge clk iff en);
	endclocking

	always @(cb) begin
		n++;
		last = $time;
	end

	initial begin
		#60;
		$display(":assert: (%0d == 1)", n);
		$display(":assert: (%0d == 25)", last);
	end
endmodule
