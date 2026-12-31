// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/445


/*
:name: global_clock_nested_module
:description: a nested module has a global clocking of its own
:tags: 14.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic c1 = 0;
	int n = 0;

	// posedges at 5, 15, 25
	initial repeat (6) #5 c1 = ~c1;

	global clocking g1 @(posedge c1);
	endclocking

	always @($global_clock) n++;

	module inner;
		logic c2 = 0;
		int n = 0;

		// posedges at 7, 21
		initial repeat (4) #7 c2 = ~c2;

		global clocking g2 @(posedge c2);
		endclocking

		always @($global_clock) n++;
	endmodule

	inner u ();

	initial begin
		#40;
		$display(":assert: (%0d == 3)", n);
		$display(":assert: (%0d == 2)", u.n);
	end
endmodule
