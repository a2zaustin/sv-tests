// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2817


/*
:name: wait_order
:description: wait_order in an instance detects events in order and out of order
:tags: 15.5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub;
	event a, b, c;
	int r1 = 0;
	int r2 = 0;
	int t1 = -1;
	int t2 = -1;

	initial begin
		wait_order (a, b, c) r1 = 1; else r1 = 2;
		t1 = $time;
	end

	initial begin
		wait_order (a, c, b) r2 = 1; else r2 = 2;
		t2 = $time;
	end

	initial begin
		#2 -> a;
		#2 -> b;
		#2 -> c;
	end
endmodule

module top;
	sub u ();

	initial begin
		#20;
		$display(":assert: (%0d == 1)", u.r1);
		$display(":assert: (%0d == 6)", u.t1);
		$display(":assert: (%0d == 2)", u.r2);
		$display(":assert: (%0d == 4)", u.t2);
	end
endmodule
