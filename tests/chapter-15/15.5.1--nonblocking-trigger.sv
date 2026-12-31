// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/40


/*
:name: nonblocking_trigger
:description: nonblocking event trigger takes effect after the process waits, also with a delay
:tags: 15.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	event e;
	int early = -1;
	int t1 = -1;
	int tcont = -1;
	int t2 = -1;

	initial begin
		#3;
		->> e;
		early = e.triggered;
		// the trigger happens in the nonblocking assign region
		@(e) t1 = $time;
		->> #5 e;
		tcont = $time;
		@(e) t2 = $time;
	end

	initial begin
		#20;
		$display(":assert: (%0d == 0)", early);
		$display(":assert: (%0d == 3)", t1);
		$display(":assert: (%0d == 3)", tcont);
		$display(":assert: (%0d == 8)", t2);
	end
endmodule
