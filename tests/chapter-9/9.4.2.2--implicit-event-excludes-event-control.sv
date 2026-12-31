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
:name: implicit_event_excludes_event_control
:description: always @* is not sensitive to a variable that appears only in an event expression
:tags: 9.4.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic b = 0;
	logic s = 0;
	logic y;
	int runs = 0;

	always @* begin
		y = @(s) b;
		runs = runs + 1;
	end

	// the change of b starts the block, the first change of s ends it
	initial begin
		#1 b = 1;
		#1 s = 1;
		#1 s = 0;
		#1 s = 1;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 1)", runs);
		$display(":assert: ('%b' == '1')", y);
	end
endmodule
