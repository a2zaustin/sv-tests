// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/822
// Based on https://github.com/aionhw/xezim/issues/823


/*
:name: clockvar_output_expression
:description: output clockvar bound to a part-select drives that select and not a signal with the name of the clockvar
:tags: 14.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if(input logic clk);
	logic [7:0] data = 8'h30;
	logic [3:0] o = 4'h7;

	clocking cb @(posedge clk);
		output o = data[3:0];
	endclocking
endinterface

module top;
	logic clk = 0;

	bus_if bus (.clk(clk));

	// posedge at 5
	initial repeat (2) #5 clk = ~clk;

	initial begin
		@(bus.cb);
		bus.cb.o <= 4'h9;
	end

	initial begin
		#20;
		$display(":assert: ('%h' == '39')", bus.data);
		$display(":assert: ('%h' == '7')", bus.o);
	end
endmodule
