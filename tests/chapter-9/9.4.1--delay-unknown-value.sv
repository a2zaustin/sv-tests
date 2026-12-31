// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1717


/*
:name: delay_unknown_value
:description: delay with an unknown bit is a zero delay
:tags: 9.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [3:0] d = 4'b010x;
	int t = -1;

	initial begin
		#d t = $time;
	end

	initial begin
		#20;
		$display(":assert: (%0d == 0)", t);
	end
endmodule
