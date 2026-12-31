// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3123


/*
:name: drive_net_resolution
:description: clocking output to a net is one more driver that is resolved with the others
:tags: 14.16.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic en = 1;
	logic v = 0;
	logic s0, s1, s2, s3;
	wire io;

	assign io = en ? v : 1'bz;

	// posedges at 5, 15
	initial repeat (4) #5 clk = ~clk;

	clocking cb @(posedge clk);
		output io;
	endclocking

	initial begin
		// the clocking block does not drive before the first synchronous drive
		#2 s0 = io;
		@(cb);
		cb.io <= 1'b1;
		#2 en = 0;
		#1 s1 = io;
		en = 1;
		#1 s2 = io;
		@(cb);
		cb.io <= 1'bz;
		#1 s3 = io;
	end

	initial begin
		#30;
		$display(":assert: ('%b' == '0')", s0);
		$display(":assert: ('%b' == '1')", s1);
		$display(":assert: ('%b' == 'x')", s2);
		$display(":assert: ('%b' == '0')", s3);
	end
endmodule
