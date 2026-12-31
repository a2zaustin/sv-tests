// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1373


/*
:name: event_packed_member
:description: event controls on members of a packed structure ignore the other members
:tags: 9.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	typedef struct packed {
		logic [1:0] hi;
		logic clk;
		logic lo;
	} bus_t;

	bus_t a = '0;
	int n_clk = 0;
	int n_hi = 0;
	int n_hi_pos = 0;

	always @(posedge a.clk) n_clk++;
	always @(a.hi) n_hi++;
	// an edge of a vector is an edge of its least significant bit
	always @(posedge a.hi) n_hi_pos++;

	initial begin
		#1 a.lo = 1;
		#1 a.clk = 1;
		#1 a.hi = 2'b10;
		#1 a.hi = 2'b11;
		#1 a.clk = 0;
		#1;
		$display(":assert: (%0d == 1)", n_clk);
		$display(":assert: (%0d == 2)", n_hi);
		$display(":assert: (%0d == 1)", n_hi_pos);
	end
endmodule
