// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/434


/*
:name: clocking_property_decl
:description: property declared in a clocking block uses the clocking event of the block
:tags: 14.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic a = 1;
	int pass = 0;
	int fail = 0;

	// posedges at 5, 15, 25
	initial repeat (6) #5 clk = ~clk;
	initial #22 a = 0;

	clocking cb @(posedge clk);
		property p_a;
			a;
		endproperty
	endclocking

	assert property (cb.p_a) pass++; else fail++;

	initial begin
		#40;
		$display(":assert: (%0d == 2)", pass);
		$display(":assert: (%0d == 1)", fail);
	end
endmodule
