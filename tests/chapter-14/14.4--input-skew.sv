// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3124


/*
:name: input_skew
:description: input skew samples the value at the end of the time step that lies the skew before the clocking event
:tags: 14.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic a = 0;
	logic b = 0;
	logic c = 0;
	logic sa, sb, sc;

	// posedges at 5, 15
	initial repeat (4) #5 clk = ~clk;

	clocking cb @(posedge clk);
		input #3 a, b, c;
	endclocking

	// the event at 15 samples the end of time step 12
	initial begin
		#11 a = 1;
		#1 b = 1;
		#1 c = 1;
	end

	initial begin
		repeat (2) @(cb);
		sa = cb.a;
		sb = cb.b;
		sc = cb.c;
	end

	initial begin
		#30;
		$display(":assert: ('%b' == '1')", sa);
		$display(":assert: ('%b' == '1')", sb);
		$display(":assert: ('%b' == '0')", sc);
	end
endmodule
