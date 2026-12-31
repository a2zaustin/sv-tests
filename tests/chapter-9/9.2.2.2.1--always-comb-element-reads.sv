// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/844
// Based on https://github.com/aionhw/xezim/issues/1375
// Based on https://github.com/aionhw/xezim/issues/2366


/*
:name: always_comb_element_reads
:description: always_comb that writes one packed element is sensitive to another element of the same variable
:tags: 9.2.2.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [7:0] a;
	logic [1:0][7:0] v;

	assign v[0] = a;
	always_comb v[1] = v[0] + 8'h01;

	initial begin
		a = 8'h10;
		#1;
		$display(":assert: ('%h' == '11')", v[1]);
		a = 8'h22;
		#1;
		$display(":assert: ('%h' == '23')", v[1]);
	end
endmodule
