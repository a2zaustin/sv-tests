// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1709
// Based on https://github.com/aionhw/xezim/issues/331


/*
:name: assoc_assign_nested_row
:description: assigning a row of a nested associative array replaces the target
:tags: 7.9.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

class holder;
	int p[int];
endclass

int m[int][int];
int a[int];
int q[$][int];
holder h = new;

initial begin
	a[9] = 9;
	m[0][1] = 1;
	m[0][2] = 2;
	a = m[0];
	$display(":assert: ((%0d == 2) and (%0d == 0) and (%0d == 2))", a.num(), a.exists(9), a[2]);
	h.p = a;
	q.push_back(a);
	a[1] = 5;
	$display(":assert: (%0d == 1)", m[0][1]);
	$display(":assert: ((%0d == 2) and (%0d == 1))", h.p.num(), h.p[1]);
	$display(":assert: ((%0d == 2) and (%0d == 1))", q[0].num(), q[0][1]);
end

endmodule
