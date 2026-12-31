// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2849
// Based on https://github.com/aionhw/xezim/issues/2521
// Based on https://github.com/aionhw/xezim/issues/816


/*
:name: packed_struct_member_declared_ranges
:description: selects of packed structure members use the declared range of the member
:tags: 7.2.1
:type: simulation elaboration parsing
*/
module top;

typedef struct packed {
	logic lead;
	logic [9:2] d;
	logic [0:7] u;
} el_t;

typedef struct packed {
	logic [2:0] tag;
	el_t [1:0] r;
} top_t;

top_t s;
int i = 1;

initial begin
	s = '0;
	s.r[i].d[2] = 1'b1;	   // bit 17 + 8
	s.r[i].d[9:8] = 2'b10;	// bit 17 + 15
	s.r[0].u[0] = 1'b1;	   // bit 7
	s.r[0].lead = 1'b1;	   // bit 16
	$display(":assert: ('%h' == '0102010080')", s);
	$display(":assert: ('%b' == '10000001')", s.r[1].d);
	$display(":assert: ('%b' == '1000')", s.r[0].u[0:3]);
	$display(":assert: ('%b%b' == '10')", s.r[0].lead, s.r[1].lead);
end

endmodule
