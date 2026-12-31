// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3104
// Based on https://github.com/aionhw/xezim/issues/703
// Based on https://github.com/aionhw/xezim/issues/935


/*
:name: fork_shared_automatic
:description: forked processes and their parent share the automatic variables of the task
:tags: 9.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int seen = -1;
	int got = -1;

	// the child reads the last write of the parent
	task automatic parent_writes();
		int a = 1;
		fork
			#2 seen = a;
		join_none
		a = 2;
	endtask

	// the parent reads the write of the child
	task automatic child_writes();
		int r = 0;
		fork
			#1 r = 7;
			#5;
		join_any
		got = r;
	endtask

	initial begin
		parent_writes();
		child_writes();
	end

	initial begin
		#10;
		$display(":assert: (%0d == 2)", seen);
		$display(":assert: (%0d == 7)", got);
	end
endmodule
