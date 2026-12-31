// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2674
// Based on https://github.com/aionhw/xezim/issues/2918
// Based on https://github.com/aionhw/xezim/issues/2673


/*
:name: array_invalid_index_write
:description: writing an array with an unknown or out-of-range index has no effect
:tags: 7.4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int a[0:3] = '{1, 2, 3, 4};
int m[2][2] = '{'{1, 2}, '{3, 4}};
int d[];
integer k;
logic signed [1:0] narrow;
longint wide;

task poke(input integer i);
	a[i] = 99;
	m[i][0] = 99;
	m[0][i] = 99;
	d[i] = 99;
endtask

initial begin
	d = new[2];
	d[0] = 5;
	d[1] = 6;
	k = 'x;
	poke(k);
	poke(4);
	poke(-1);
	narrow = -1;			// not element 3
	a[narrow] = 99;
	wide = 64'h1_0000_0000; // not element 0
	a[wide] = 99;
	$display(":assert: ((%0d == 1) and (%0d == 2) and (%0d == 3) and (%0d == 4))",
		a[0], a[1], a[2], a[3]);
	$display(":assert: ((%0d == 1) and (%0d == 2) and (%0d == 3) and (%0d == 4))",
		m[0][0], m[0][1], m[1][0], m[1][1]);
	$display(":assert: ((%0d == 2) and (%0d == 5) and (%0d == 6))", d.size(), d[0], d[1]);
end

endmodule
