// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/16
// Based on https://github.com/aionhw/xezim/issues/1716


/*
:name: fork_loop_copy
:description: variable declared in a fork block is a copy for each iteration of the loop
:tags: 9.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int t [4] = '{-1, -1, -1, -1};

	initial
		for (int j = 1; j <= 3; j++)
			fork
				automatic int k = j;
				#k t[k] = $time;
			join_none

	initial begin
		#10;
		$display(":assert: (%0d == 1 and %0d == 2 and %0d == 3)", t[1], t[2], t[3]);
	end
endmodule
