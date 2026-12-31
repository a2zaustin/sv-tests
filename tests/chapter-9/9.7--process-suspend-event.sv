// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3145


/*
:name: process_suspend_event
:description: a process suspended while it waits for an event misses the event and waits again after resume
:tags: 9.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	process p;
	event e;
	int stage = 0;
	int s0 = -1;
	int s1 = -1;

	initial begin
		p = process::self();
		@(e) stage = 1;
		@(e) stage = 2;
	end

	initial begin
		#1 p.suspend();
		#1 -> e;
		#1 p.resume();
		#1 s0 = stage;
		-> e;
		#1 s1 = stage;
		$display(":assert: (%0d == 0)", s0);
		$display(":assert: (%0d == 1)", s1);
	end
endmodule
