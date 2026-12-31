// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1430


/*
:name: implicit_event_nonblocking_target
:description: always @* runs again when a variable it reads gets its own nonblocking update
:tags: 9.4.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic [7:0] a = 0;
	logic [7:0] b = 0;
	logic [7:0] tmp;
	logic [7:0] prod;

	always @(*) begin
		tmp <= b;
		prod <= a * tmp;
	end

	initial begin
		#1;
		a = 3;
		b = 7;
	end

	initial begin
		#3;
		$display(":assert: (%0d == 21)", prod);
	end
endmodule
