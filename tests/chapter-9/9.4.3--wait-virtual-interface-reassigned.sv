// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3154


/*
:name: wait_virtual_interface_reassigned
:description: wait ends when its virtual interface is assigned an instance that makes the condition true
:tags: 9.4.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
	logic [3:0] data = 0;
endinterface

module top;
	bus_if a ();
	bus_if b ();
	virtual bus_if vif = a;
	int t = -1;

	initial begin
		wait (vif.data == 6);
		t = $time;
	end

	initial begin
		#1 b.data = 6;
		#11 vif = b;
		#5;
		$display(":assert: (%0d == 12)", t);
	end
endmodule
