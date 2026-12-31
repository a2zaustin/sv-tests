// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2178
// Based on https://github.com/aionhw/xezim/issues/1346


/*
:name: always_comb_time_zero
:description: always_comb runs once at time zero and always @* waits for a change
:tags: 9.2.2.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [3:0] k = 4'h5;
	logic [3:0] c, s;

	always_comb c = 4'h9;
	always @* s = k;

	initial begin
		#1;
		$display(":assert: ('%h' == '9')", c);
		$display(":assert: ('%h' == 'x')", s);
		k = 4'h6;
		#1;
		$display(":assert: ('%h' == '6')", s);
	end
endmodule
