// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3230


/*
:name: sort_with_key
:description: sorting strings, structures by a member and integers by an expression
:tags: 7.12.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	string n;
	int v;
} s_t;

s_t s[$];
int q[$] = {3, 1, 2};

function automatic string sorted(string l[$]);
	l.sort();
	sorted = "";
	foreach (l[i])
		sorted = {sorted, l[i], ","};
endfunction

initial begin
	$display(":assert: ('%s' == 'aaa,b,pear,')", sorted('{"pear", "b", "aaa"}));

	s.push_back('{"m", 20});
	s.push_back('{"n", 30});
	s.push_back('{"o", 10});
	s.sort with (item.v);
	$display(":assert: ('%s%s%s' == 'omn')", s[0].n, s[1].n, s[2].n);
	s.rsort(x) with (x.v);
	$display(":assert: ('%s%s%s' == 'nmo')", s[0].n, s[1].n, s[2].n);

	q.sort with (-item);
	$display(":assert: ((%0d == 3) and (%0d == 2) and (%0d == 1))", q[0], q[1], q[2]);
end

endmodule
