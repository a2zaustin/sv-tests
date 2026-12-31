// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/354
// Based on https://github.com/aionhw/xezim/issues/985
// Based on https://github.com/aionhw/xezim/issues/997


/*
:name: packed_select_in_unpacked_element
:description: selects into packed elements of multidimensional unpacked arrays
:tags: 7.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct packed {
	logic [31:0] addr;
	logic [7:0] id;
} le_t;

logic [1:0][7:0] d[2][2];
logic [1:0][7:0] e[2];
le_t [1:0] b[2];
logic [7:0] c;
int i = 1;

always_comb c = d[i][0][1];

initial begin
	d[1][0] = '0;
	e[1] = '0;
	d[i][0][1] = 8'hab;
	d[i][0][0][3:0] = 4'h5;
	e[i][1] <= 8'hcd;
	b[0][1] <= 40'hdead0000a5;
	#1;
	$display(":assert: ('%h' == 'ab05')", d[1][0]);
	$display(":assert: ('%h' == 'ab')", c);
	$display(":assert: ('%h' == 'cd00')", e[1]);
	$display(":assert: ('%h' == 'dead0000a5')", b[0][1]);
	$display(":assert: ('%h' == 'dead0000')", b[0][1].addr);
end

endmodule
