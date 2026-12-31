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
:name: event_expression_result
:description: event control on an expression ignores operand changes that keep the result
:tags: 9.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int a = 0;
	int n = 0;

	always @(a > 2) n++;

	initial begin
		#1 a = 1;
		#1 a = 3;
		#1 a = 5;
		#1 a = 0;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 2)", n);
	end
endmodule
