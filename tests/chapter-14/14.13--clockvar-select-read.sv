// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/640
// Based on https://github.com/aionhw/xezim/issues/1850
// Based on https://github.com/aionhw/xezim/issues/1970


/*
:name: clockvar_select_read
:description: selects of input clockvars read the sampled value inside a function
:tags: 14.13
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	typedef struct packed {
		logic v;
		logic [3:0] d;
	} s_t;

	logic clk = 0;
	s_t s = 5'h15;
	logic [1:0][7:0] w = 16'hb3a4;
	logic [3:0] arr [2] = '{4'h6, 4'h9};
	logic [3:0] got_s, got_a;
	logic [7:0] got_w;

	// posedge at 5
	initial repeat (2) #5 clk = ~clk;

	clocking cb @(posedge clk);
		input s, w, arr;
	endclocking

	function void grab();
		got_s = cb.s.d;
		got_w = cb.w[1];
		got_a = cb.arr[1];
	endfunction

	initial begin
		// change the signals after they were sampled
		#7;
		s = 5'h00;
		w = 16'h0000;
		arr[1] = 4'h0;
		#1 grab();
		$display(":assert: ('%h' == '5')", got_s);
		$display(":assert: ('%h' == 'b3')", got_w);
		$display(":assert: ('%h' == '9')", got_a);
	end
endmodule
