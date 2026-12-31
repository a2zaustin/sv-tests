// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2201


/*
:name: event_own_write
:description: an always block does not see changes it makes itself while it runs
:tags: 9.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [7:0] d = 0;
	logic [3:0] n = 0;
	int runs = 0;

	always @(d or n) begin
		n = 0;
		n = n + 1;
		runs++;
	end

	initial begin
		#1 d = 3;
		#1 d = 4;
		#1 n = 7;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 3)", runs);
		$display(":assert: (%0d == 1)", n);
	end
endmodule
