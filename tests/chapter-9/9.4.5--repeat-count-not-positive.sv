// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1717


/*
:name: repeat_count_not_positive
:description: intra-assignment repeat count that is negative, zero or unknown does not wait for the event
:tags: 9.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	int neg = -3;
	int zero = 0;
	logic [3:0] unknown = 4'bxxxx;
	int a = 0;
	int b = 0;
	int c = 0;
	int t = -1;

	initial begin
		a = repeat (neg) @(posedge clk) 1;
		b = repeat (zero) @(posedge clk) 2;
		c = repeat (unknown) @(posedge clk) 3;
		t = $time;
	end

	initial #5 clk = 1;

	initial begin
		#10;
		$display(":assert: (%0d == 1)", a);
		$display(":assert: (%0d == 2)", b);
		$display(":assert: (%0d == 3)", c);
		$display(":assert: (%0d == 0)", t);
	end
endmodule
