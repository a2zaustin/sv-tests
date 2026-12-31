// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1072


/*
:name: wait_fork_grandchild
:description: wait fork waits for immediate children and not for their descendants
:tags: 9.6.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int done = 0;
	int at_wait = -1;
	int t = -1;

	initial begin
		fork
			begin
				fork
					#10 done = 1;
				join_none
			end
			#3;
		join_none
		wait fork;
		t = $time;
		at_wait = done;
	end

	initial begin
		#20;
		$display(":assert: (%0d == 3)", t);
		$display(":assert: (%0d == 0)", at_wait);
		$display(":assert: (%0d == 1)", done);
	end
endmodule
