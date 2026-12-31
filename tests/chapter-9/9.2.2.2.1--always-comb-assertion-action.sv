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
:name: always_comb_assertion_action
:description: always_comb is sensitive to the condition of an immediate assertion but not to its action block
:tags: 9.2.2.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int a = 1;
	int e = 2;
	int dis = 0;
	int y;
	int runs = 0;
	int r0, r1, r2;

	always_comb begin
		y = a;
		assert (a != e) else $display("failed %0d", dis);
		runs = runs + 1;
	end

	initial begin
		#1 r0 = runs;
		dis = 1;
		#1 r1 = runs;
		e = 3;
		#1 r2 = runs;
	end

	initial begin
		#5;
		$display(":assert: (%0d == 0)", r1 - r0);
		$display(":assert: (%0d == 1)", r2 - r1);
	end
endmodule
