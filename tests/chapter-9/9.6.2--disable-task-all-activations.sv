// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1718


/*
:name: disable_task_all_activations
:description: disable of a task ends all its activations and their callers continue
:tags: 9.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int done [2] = '{0, 0};
	int t [2] = '{-1, -1};

	task automatic work(int i);
		#10 done[i] = 1;
	endtask

	initial begin
		work(0);
		t[0] = $time;
	end

	initial begin
		work(1);
		t[1] = $time;
	end

	initial #4 disable work;

	initial begin
		#20;
		$display(":assert: (%0d == 0 and %0d == 0)", done[0], done[1]);
		$display(":assert: (%0d == 4 and %0d == 4)", t[0], t[1]);
	end
endmodule
