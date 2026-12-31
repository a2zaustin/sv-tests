// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1534
// Based on https://github.com/aionhw/xezim/issues/1956
// Based on https://github.com/aionhw/xezim/issues/1561


/*
:name: packed_array_invalid_index
:description: out-of-range indexes of an inner packed dimension do not reach the neighbouring element
:tags: 7.4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

logic [3:0][5:0][7:0] a;
bit [1:0][3:0][7:0] m;
logic [2:0] k = 3'd6;
int neg = -1;

initial begin
	a = '0;
	m = '0;
	a[1][k] = 8'hee;
	m[1][neg] = 8'hee;
	$display(":assert: (%0d == 1)", a == '0);
	$display(":assert: (%0d == 1)", m == '0);
	$display(":assert: ('%b' == 'xxxxxxxx')", a[1][k]);
	$display(":assert: ('%b' == '00000000')", m[1][neg]);
	// only bits 6 and 7 exist
	a[0][2][k+:4] = 4'hf;
	$display(":assert: (('%h' == 'c0') and ('%h' == '00'))", a[0][2], a[0][3]);
	k = 3'bx01;
	a[1][k] = 8'hee;
	$display(":assert: ('%h' == '000000000000')", a[1]);
end

endmodule
