// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1504


/*
:name: wait_event_statement
:description: wait statement whose statement is an event control
:tags: 9.4.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic c = 0;
	int t1 = -1;
	int t2 = -1;

	// posedges at 5, 15, 25
	initial repeat (6) #5 clk = ~clk;
	initial #12 c = 1;

	initial begin
		wait (c) @(posedge clk);
		t1 = $time;
		wait (c) @(posedge clk);
		t2 = $time;
	end

	initial begin
		#40;
		$display(":assert: (%0d == 15)", t1);
		$display(":assert: (%0d == 25)", t2);
	end
endmodule
