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
:name: process_kill_self
:description: a process that kills itself stops at once together with its children
:tags: 9.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	process me;
	int child = 0;
	int after = 0;

	initial begin
		me = process::self();
		fork
			#5 child = 1;
		join_none
		#1 me.kill();
		after = 1;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 0)", child);
		$display(":assert: (%0d == 0)", after);
	end
endmodule
