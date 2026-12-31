// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1716


/*
:name: always_latch_inside
:description: always_latch enabled by an inside expression
:tags: 9.2.2.3
:type: simulation elaboration parsing
*/
module top;
	logic [1:0] sel = 1;
	logic [3:0] d = 5;
	logic [3:0] q;

	always_latch if (sel inside {2'd1, 2'd2}) q = d;

	initial begin
		#1;
		$display(":assert: (%0d == 5)", q);
		sel = 0;
		#1 d = 6;
		#1;
		$display(":assert: (%0d == 5)", q);
		sel = 2;
		#1;
		$display(":assert: (%0d == 6)", q);
	end
endmodule
