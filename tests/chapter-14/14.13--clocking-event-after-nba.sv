// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/356


/*
:name: clocking_event_after_nba
:description: a process resumed by a clocking block sees the new samples and the nonblocking updates of the clock edge
:tags: 14.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	int cnt = 0;
	int live = -1;
	int step = -1;
	int zero = -1;

	// posedges at 5, 15
	initial repeat (4) #5 clk = ~clk;

	always @(posedge clk) cnt <= cnt + 1;

	clocking cb @(posedge clk);
		input cnt;
	endclocking

	clocking cb0 @(posedge clk);
		input #0 cnt;
	endclocking

	always @(cb) begin
		live = cnt;
		step = cb.cnt;
	end

	always @(cb0) zero = cb0.cnt;

	initial begin
		#18;
		$display(":assert: (%0d == 2)", live);
		$display(":assert: (%0d == 1)", step);
		$display(":assert: (%0d == 2)", zero);
	end
endmodule
