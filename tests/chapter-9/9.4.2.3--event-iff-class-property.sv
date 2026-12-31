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
:name: event_iff_class_property
:description: iff condition on a class property is tested when the property in the event expression changes
:tags: 9.4.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	class item;
		int v;
		bit en;
	endclass

	item c = new;
	int n = 0;

	always @(c.v iff c.en) n++;

	initial begin
		#1 c.v = 1;
		#1 c.en = 1;
		#1 c.v = 2;
		#1 c.en = 0;
		#1 c.v = 3;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 1)", n);
	end
endmodule
