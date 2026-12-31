// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/867
// Based on https://github.com/aionhw/xezim/issues/1471
// Based on https://github.com/aionhw/xezim/issues/1045


/*
:name: unpacked_array_indexed_slices
:description: indexed slices of unpacked arrays as sources and targets
:tags: 7.4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef int pair_t[2];

int a[7:0] = '{7, 6, 5, 4, 3, 2, 1, 0};
int c[0:7] = '{0, 10, 20, 30, 40, 50, 60, 70};
int b[4];
int j = 2;

function automatic pair_t f();
	return '{1, 2};
endfunction

initial begin
	b = a[7-:4];
	$display(":assert: ((%0d == 7) and (%0d == 6) and (%0d == 5) and (%0d == 4))",
		b[0], b[1], b[2], b[3]);
	b = a[j+:4];
	$display(":assert: ((%0d == 5) and (%0d == 4) and (%0d == 3) and (%0d == 2))",
		b[0], b[1], b[2], b[3]);
	b = c[5-:4];
	$display(":assert: ((%0d == 20) and (%0d == 30) and (%0d == 40) and (%0d == 50))",
		b[0], b[1], b[2], b[3]);

	a[1+:2] = '{90, 91};
	$display(":assert: ((%0d == 3) and (%0d == 90) and (%0d == 91) and (%0d == 0))",
		a[3], a[2], a[1], a[0]);
	c[6:7] = f();
	$display(":assert: ((%0d == 50) and (%0d == 1) and (%0d == 2))", c[5], c[6], c[7]);
end

endmodule
