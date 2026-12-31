// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2678


/*
:name: always_comb_dynamic_element_bit
:description: always_comb that reads one bit of a dynamic array element follows a write of that bit
:tags: 9.2.2.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [7:0] d [] = '{8'h01, 8'h01};
	int i = 1;
	logic o;

	always_comb o = d[i][0];

	initial begin
		#1;
		$display(":assert: ('%b' == '1')", o);
		d[1][0] = 0;
		#1;
		$display(":assert: ('%b' == '0')", o);
	end
endmodule
