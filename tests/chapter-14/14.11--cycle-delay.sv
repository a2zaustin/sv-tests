// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/491


/*
:name: cycle_delay
:description: cycle delays with a variable, an expression and zero cycles
:tags: 14.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	int n = 2;
	int t1 = -1;
	int t2 = -1;
	int t3 = -1;
	int t4 = -1;

	// posedges at 5, 15, 25, 35, 45, 55, 65
	initial repeat (14) #5 clk = ~clk;

	default clocking cb @(posedge clk);
	endclocking

	initial begin
		##n;
		t1 = $time;
		// the clocking event has already occurred in this time step
		##0;
		t2 = $time;
		#3;
		// no clocking event yet in this time step
		##0;
		t3 = $time;
		##(n + 1);
		t4 = $time;
	end

	initial begin
		#80;
		$display(":assert: (%0d == 15)", t1);
		$display(":assert: (%0d == 15)", t2);
		$display(":assert: (%0d == 25)", t3);
		$display(":assert: (%0d == 55)", t4);
	end
endmodule
