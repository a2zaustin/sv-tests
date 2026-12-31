// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3084
// Based on https://github.com/aionhw/xezim/issues/2174


/*
:name: dynamic_fixed_array_assignment
:description: assignments between fixed-size arrays, dynamic arrays and queues
:tags: 7.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	byte sd[4];
} s_t;

int a[2][3:1];
int b[];
int q[$];
byte d[];
s_t p;

initial begin
	b = '{7, 8, 9};
	q = '{4, 5, 6};
	a[1] = b;
	a[0] = q;
	$display(":assert: ((%0d == 7) and (%0d == 8) and (%0d == 9))", a[1][3], a[1][2], a[1][1]);
	$display(":assert: ((%0d == 4) and (%0d == 5) and (%0d == 6))", a[0][3], a[0][2], a[0][1]);

	// the target takes the size of the source
	b = a[0][3:2];
	$display(":assert: ((%0d == 2) and (%0d == 4) and (%0d == 5))", b.size(), b[0], b[1]);
	q = a[1];
	$display(":assert: ((%0d == 3) and (%0d == 7) and (%0d == 9))", q.size(), q[0], q[2]);
	p.sd = '{1, 2, 3, 4};
	d = p.sd;
	$display(":assert: ((%0d == 4) and (%0d == 1) and (%0d == 4))", d.size(), d[0], d[3]);
end

endmodule
