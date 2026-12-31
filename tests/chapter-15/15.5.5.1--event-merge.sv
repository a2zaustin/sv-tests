// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/786


/*
:name: event_merge
:description: assigning an event redirects later waits but not a process that is already blocked
:tags: 15.5.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	event a, b;
	int blocked = 0;
	int t = -1;

	// waits on the original event of a
	initial @(a) blocked = 1;

	initial begin
		#5 a = b;
		@(a) t = $time;
	end

	initial #10 -> b;

	initial begin
		#20;
		$display(":assert: (%0d == 0)", blocked);
		$display(":assert: (%0d == 10)", t);
	end
endmodule
