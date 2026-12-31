// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/914
// Based on https://github.com/aionhw/xezim/issues/1789
// Based on https://github.com/aionhw/xezim/issues/1807


/*
:name: struct_whole_copy
:description: whole structure assignment copies nested, array, dynamic array and queue members by value
:tags: 7.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	int x;
	int t[2];
} in_t;

typedef struct {
	in_t in;
	string name;
	int d[];
	int q[$];
} s_t;

class holder;
	s_t p;
	function void take(s_t f);
		p = f;
	endfunction
endclass

holder h = new;
s_t s, r;

initial begin
	s.in.x = 1;
	s.in.t = '{2, 3};
	s.name = "abc";
	s.d = {4, 5};
	s.q = {6};
	h.take(s);
	r = h.p;

	// later changes of the source do not reach the copies
	s.in.t[1] = 99;
	s.d[0] = 99;
	s.q.push_back(99);
	h.p.in.x = 98;

	$display(":assert: ((%0d == 98) and (%0d == 2) and (%0d == 3))",
		h.p.in.x, h.p.in.t[0], h.p.in.t[1]);
	$display(":assert: ((%0d == 1) and (%0d == 2) and (%0d == 3))",
		r.in.x, r.in.t[0], r.in.t[1]);
	$display(":assert: ('%s' == 'abc')", r.name);
	$display(":assert: ((%0d == 2) and (%0d == 4) and (%0d == 5))",
		r.d.size(), r.d[0], r.d[1]);
	$display(":assert: ((%0d == 1) and (%0d == 6))", r.q.size(), r.q[0]);
end

endmodule
