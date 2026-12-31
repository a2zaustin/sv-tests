// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/582
// Based on https://github.com/aionhw/xezim/issues/1663
// Based on https://github.com/aionhw/xezim/issues/956
// Based on https://github.com/aionhw/xezim/issues/2515


/*
:name: assoc_partial_write_allocates
:description: writing part of a nonexistent element allocates it with its default value
:tags: 7.8.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	int x = 1;
	int y = 2;
} xy_t;

typedef struct {
	int id;
	int v[3];
} arr_t;

bit [15:0] b[int];
logic [15:0] l[int];
xy_t s[int];
arr_t r[int];
int c[string];

initial begin
	b[1][15:8] = 8'hab;
	$display(":assert: ((%0d == 1) and ('%h' == 'ab00'))", b.num(), b[1]);
	$display(":assert: ('%b%b' == '10')", b[1][9], b[1][10]);
	l[1][7:0] = 8'hcd;
	$display(":assert: ((%0d == 1) and ('%h' == 'xxcd'))", l.num(), l[1]);
	s[2].x = 5;
	$display(":assert: ((%0d == 1) and (%0d == 5) and (%0d == 2))", s.num(), s[2].x, s[2].y);
	r[5].v[2] = 8;
	$display(":assert: ((%0d == 1) and (%0d == 0) and (%0d == 8))", r.num(), r[5].v[0], r[5].v[2]);
	c["a"]++;
	c["a"] += 4;
	$display(":assert: ((%0d == 1) and (%0d == 5))", c.num(), c["a"]);
end

endmodule
