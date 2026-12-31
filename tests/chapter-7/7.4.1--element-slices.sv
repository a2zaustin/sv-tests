// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1372
// Based on https://github.com/aionhw/xezim/issues/353
// Based on https://github.com/aionhw/xezim/issues/2526


/*
:name: packed_array_element_slices
:description: part-selects of a multidimensional packed array select whole elements
:tags: 7.4.1
:type: simulation elaboration parsing
*/
module top;

logic [3:0][5:0][7:0] a;
int k = 1;
logic p = 1'b1;
logic q = 1'b1;

initial begin
	a = '0;
	a[2][4:2] = 24'hc4c3c2;
	a[0][k+:2] = 16'hbbaa;
	// the target is one 8-bit element, so the sum keeps its carry
	a[1][0+:1] = p + q;
	$display(":assert: (%0d == 24)", $bits(a[2][4:2]));
	$display(":assert: (%0d == 96)", $bits(a[2:1]));
	$display(":assert: ('%h' == '00c4c3c20000')", a[2]);
	$display(":assert: ('%h' == 'c3c2')", a[2][3-:2]);
	$display(":assert: ('%h' == 'c')", a[2][3][7:4]);
	$display(":assert: ('%h' == '000000bbaa00')", a[0]);
	$display(":assert: ('%h' == '000000000002000000bbaa00')", a[1:0]);
end

endmodule
