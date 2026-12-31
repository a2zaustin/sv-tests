// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3092
// Based on https://github.com/aionhw/xezim/issues/1205


/*
:name: event_method_call
:description: event controls on a queue method and on a function call wait for a change of the result
:tags: 9.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int q [$];
	int x = 0;
	int n_size = 0;
	int n_half = 0;

	function automatic int half(input int a);
		return a / 2;
	endfunction

	always @(q.size()) n_size++;
	always @(half(x)) n_half++;

	initial begin
		#1 q.push_back(1);
		#1 q[0] = 9;
		#1 q.push_back(2);
		// half(x) stays 0, then changes to 1
		#1 x = 1;
		#1 x = 2;
		#1;
		$display(":assert: (%0d == 2)", n_size);
		$display(":assert: (%0d == 1)", n_half);
	end
endmodule
