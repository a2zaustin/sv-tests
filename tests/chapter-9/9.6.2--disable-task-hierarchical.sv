// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2259


/*
:name: disable_task_hierarchical
:description: disable of a task in one instance ends that activation only and its caller continues
:tags: 9.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub;
	int done = 0;

	task work();
		#10 done = 1;
	endtask
endmodule

module top;
	int t = -1;

	sub u ();
	sub w ();

	initial begin
		u.work();
		t = $time;
	end

	initial w.work();

	initial #4 disable u.work;

	initial begin
		#20;
		$display(":assert: (%0d == 4)", t);
		$display(":assert: (%0d == 0)", u.done);
		$display(":assert: (%0d == 1)", w.done);
	end
endmodule
