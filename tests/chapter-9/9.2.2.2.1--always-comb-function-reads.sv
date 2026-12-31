// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/592
// Based on https://github.com/aionhw/xezim/issues/2508


/*
:name: always_comb_function_reads
:description: always_comb is sensitive to variables read by nested functions
:tags: 9.2.2.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [3:0] x = 2;
	logic [3:0] y = 1;
	logic [3:0] out;

	function automatic logic [3:0] g();
		return x;
	endfunction

	// the argument hides the module variable that g reads
	function automatic logic [3:0] f(input logic [3:0] x);
		return g() + x;
	endfunction

	always_comb out = f(y);

	initial begin
		#1;
		$display(":assert: (%0d == 3)", out);
		x = 5;
		#1;
		$display(":assert: (%0d == 6)", out);
	end
endmodule
