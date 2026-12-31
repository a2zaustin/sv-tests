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
:name: process_await_member
:description: await of a process handle held in a class object
:tags: 9.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	class holder;
		process p;
	endclass

	holder h;
	int t = -1;

	initial begin
		h = new;
		fork
			begin
				h.p = process::self();
				#10;
			end
		join_none
		wait (h.p != null);
		h.p.await();
		t = $time;
	end

	initial begin
		#20;
		$display(":assert: (%0d == 10)", t);
	end
endmodule
