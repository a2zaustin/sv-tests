// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1068


/*
:name: disable_from_forever
:description: disable of an enclosing block leaves a forever loop before its delay
:tags: 9.6.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int n = 0;
	int t = -1;

	initial begin
		begin : blk
			forever begin
				n++;
				if (n == 3) disable blk;
				#1;
			end
		end
		t = $time;
	end

	initial begin
		#5;
		$display(":assert: (%0d == 3)", n);
		$display(":assert: (%0d == 2)", t);
	end
endmodule
