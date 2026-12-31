// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1568
// Based on https://github.com/aionhw/xezim-core/issues/248


/*
:name: packed_array_ascending_negative_ranges
:description: element selects of packed arrays with ascending and negative ranges
:tags: 7.4.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct packed {
	logic [3:0] a;
	logic [3:0] b;
} s_t;

logic [0:2][7:0] p = 24'h112233;
logic [1:-1][1:0] n = 6'b11_10_01;
s_t [0:3] x = 32'h12345678;
wire [1:0] c = n[-1];
int k = 1;

initial begin
	$display(":assert: (('%h' == '11') and ('%h' == '33'))", p[0], p[2]);
	$display(":assert: ('%h' == '2233')", p[1:2]);
	$display(":assert: (('%b' == '11') and ('%b' == '01'))", n[1], n[-1]);
	$display(":assert: (('%h' == '1') and ('%h' == '8') and ('%h' == '34'))",
		x[0].a, x[3].b, x[k]);
	#1;
	$display(":assert: ('%b' == '01')", c);
	n[-1] = 2'b10;
	#1;
	$display(":assert: ('%b' == '10')", c);
	$display(":assert: ('%b' == '111010')", n);
end

endmodule
