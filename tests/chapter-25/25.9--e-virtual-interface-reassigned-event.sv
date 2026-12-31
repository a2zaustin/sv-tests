// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2742


/*
:name: e_virtual_interface_reassigned_event
:description: each event control through a virtual interface uses the instance assigned when the wait starts
:tags: 25.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
interface bus_if;
	logic a = 0;
endinterface

module top;
	bus_if i ();
	bus_if j ();
	virtual bus_if vif = i;
	int t [$];

	initial begin
		repeat (2) begin
			@(posedge vif.a) t.push_back($time);
			#5;
		end
	end

	initial begin
		#10 i.a = 1;
		#2 vif = j;
		#18 j.a = 1;
		#5;
		$display(":assert: (%0d == 2)", t.size());
		$display(":assert: (%0d == 10 and %0d == 30)", t[0], t[1]);
	end
endmodule
