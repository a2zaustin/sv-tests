// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/785


/*
:name: global_clock_parent_instance
:description: $global_clock in a module without global clocking refers to the one of its parent
:tags: 14.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub;
	int n = 0;
	always @($global_clock) n++;
endmodule

module top;
	logic clk = 0;

	// posedges at 5, 15, 25
	initial repeat (6) #5 clk = ~clk;

	global clocking gc @(posedge clk);
	endclocking

	sub u ();

	initial begin
		#40;
		$display(":assert: (%0d == 3)", u.n);
	end
endmodule
