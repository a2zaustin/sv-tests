// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2432
// Based on https://github.com/aionhw/xezim/issues/2796
// Based on https://github.com/aionhw/xezim/issues/950


/*
:name: event_class_property
:description: event controls on properties of a class object
:tags: 9.4.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class item;
	int v;
	bit e;
	bit [3:0] b;
endclass

module top;
	item c = new;
	int n_v = 0;
	int n_e = 0;
	int n_b = 0;

	always @(c.v) n_v++;
	always @(posedge c.e) n_e++;
	always @(c.b[2]) n_b++;

	initial begin
		#1 c.v = 1;
		c.e = 1;
		#1 c.v = 2;
		c.e = 0;
		#1 c.b = 4'b0001;
		#1 c.b = 4'b0100;
		#1;
		$display(":assert: (%0d == 2)", n_v);
		$display(":assert: (%0d == 1)", n_e);
		$display(":assert: (%0d == 1)", n_b);
	end
endmodule
