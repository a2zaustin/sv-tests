// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/160


/*
:name: nonblocking_delay_always
:description: nonblocking intra-assignment delay in an always block keeps pulses shorter than the delay
:tags: 9.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	parameter int DELAY = 10;
	logic d = 0;
	logic q = 0;
	logic q14, q16, q19;

	always @(d) begin
		q <= #(DELAY) d;
	end

	// q changes at 15 and 18
	initial begin
		#5 d = 1;
		#3 d = 0;
		#6 q14 = q;
		#2 q16 = q;
		#3 q19 = q;
	end

	initial begin
		#30;
		$display(":assert: ('%b%b%b' == '010')", q14, q16, q19);
	end
endmodule
