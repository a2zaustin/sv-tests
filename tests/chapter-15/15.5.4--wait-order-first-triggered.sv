// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2953


/*
:name: wait_order_first_triggered
:description: wait_order accepts a first event already triggered in the time step and repeats of earlier events
:tags: 15.5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	event a, b;
	int r = 0;
	int t = -1;

	initial begin
		#1;
		-> a;
		wait_order (a, b) r = 1; else r = 2;
		t = $time;
	end

	initial begin
		#3 -> a;
		#2 -> b;
	end

	initial begin
		#20;
		$display(":assert: (%0d == 1)", r);
		$display(":assert: (%0d == 5)", t);
	end
endmodule
