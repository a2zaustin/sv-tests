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
:name: disable_block_forked_child
:description: disable of a block ends processes forked in it with join_none
:tags: 9.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int late = 0;
	int t = -1;

	initial begin
		begin : blk
			fork
				#5 late = 1;
			join_none
			#1 disable blk;
		end
		t = $time;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 0)", late);
		$display(":assert: (%0d == 1)", t);
	end
endmodule
