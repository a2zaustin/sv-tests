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
:name: intra_event_list_iff
:description: intra-assignment event controls with an event list and with an iff condition
:tags: 9.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic p = 0;
	logic q = 1;
	logic en = 0;
	logic d = 1;
	logic y1 = 0;
	logic y2 = 1;
	int t1 = -1;
	int t2 = -1;

	initial begin
		y1 = @(posedge p or negedge q) d;
		t1 = $time;
		y2 = @(posedge p iff en) d;
		t2 = $time;
	end

	initial begin
		#2 d = 0;
		#3 q = 0;
		#3 p = 1;
		#1 p = 0;
		#1 en = 1;
		#2 p = 1;
	end

	initial begin
		#20;
		$display(":assert: (%0d == 5)", t1);
		$display(":assert: ('%b' == '1')", y1);
		$display(":assert: (%0d == 12)", t2);
		$display(":assert: ('%b' == '0')", y2);
	end
endmodule
