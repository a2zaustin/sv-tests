// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/639


/*
:name: event_triggered_class
:description: triggered state of a class event lasts until the end of the time step
:tags: 15.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class monitor;
	event ev;
	int t = -1;

	task sample();
		wait (ev.triggered);
		t = $time;
	endtask
endclass

module top;
	monitor m;
	int prev = -1;
	int now = -1;
	int later = -1;
	int tearly = -1;

	initial begin
		m = new;
		#1;
		wait (m.ev.triggered);
		tearly = $time;
	end

	initial begin
		#4 prev = m.ev.triggered;
		#1 -> m.ev;
		now = m.ev.triggered;
		// does not block although the trigger came first
		m.sample();
		#1 later = m.ev.triggered;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 0)", prev);
		$display(":assert: (%0d == 1)", now);
		$display(":assert: (%0d == 0)", later);
		$display(":assert: (%0d == 5)", tearly);
		$display(":assert: (%0d == 5)", m.t);
	end
endmodule
