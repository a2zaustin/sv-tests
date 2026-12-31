// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/45
// Based on https://github.com/aionhw/xezim/issues/1900


/*
:name: modport_clocking_class_driver
:description: clocking block used through the modport of a virtual interface in a class
:tags: 14.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if(input logic clk, input logic [3:0] gnt);
	logic req = 0;

	clocking cb @(posedge clk);
		input gnt;
		output req;
	endclocking

	modport tb (clocking cb);
endinterface

class driver;
	virtual bus_if.tb vif;
	logic [3:0] seen;

	task run();
		@(vif.cb);
		vif.cb.req <= 1'b1;
		@(vif.cb);
		seen = vif.cb.gnt;
	endtask
endclass

module top;
	logic clk = 0;
	logic [3:0] grant = 4'h2;
	driver d;

	// posedges at 5, 15
	initial repeat (4) #5 clk = ~clk;

	bus_if bus (.clk(clk), .gnt(grant));

	initial #12 grant = 4'h7;

	initial begin
		d = new;
		d.vif = bus;
		d.run();
	end

	initial begin
		#30;
		$display(":assert: ('%b' == '1')", bus.req);
		$display(":assert: ('%h' == '7')", d.seen);
	end
endmodule
