// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1332


/*
:name: default_clocking_by_name
:description: existing negedge clocking block named as the default clocking
:tags: 14.12
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	int t1 = -1;
	int t2 = -1;

	// negedges at 10, 20, 30, 40
	initial repeat (8) #5 clk = ~clk;

	clocking cbn @(negedge clk);
	endclocking

	default clocking cbn;

	initial begin
		##2;
		t1 = $time;
		repeat (2) @cbn;
		t2 = $time;
	end

	initial begin
		#60;
		$display(":assert: (%0d == 20)", t1);
		$display(":assert: (%0d == 40)", t2);
	end
endmodule
