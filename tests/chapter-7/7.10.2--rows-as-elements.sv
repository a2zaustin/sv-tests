// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1086
// Based on https://github.com/aionhw/xezim/issues/1492
// Based on https://github.com/aionhw/xezim/issues/2150


/*
:name: queue_rows_as_elements
:description: push, insert and pop of whole rows on queues of arrays and queues of queues
:tags: 7.10.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef int pair_t[2];
typedef int q_t[$];

pair_t q[$];
pair_t p;
q_t qq[$];

function automatic q_t mk(int n);
	q_t r;
	for (int i = 1; i <= n; i++)
		r.push_back(i);
	return r;
endfunction

initial begin
	q.push_back('{1, 2});
	q.push_back('{3, 4});
	q.push_front('{5, 6});
	p = q.pop_front();
	$display(":assert: ((%0d == 5) and (%0d == 6))", p[0], p[1]);
	p = q.pop_back();
	$display(":assert: ((%0d == 3) and (%0d == 4))", p[0], p[1]);
	$display(":assert: ((%0d == 1) and (%0d == 1) and (%0d == 2))", q.size(), q[0][0], q[0][1]);

	qq.push_back({7, 8});
	qq.push_back(mk(3));
	qq.insert(1, '{9});
	$display(":assert: ((%0d == 3) and (%0d == 2) and (%0d == 1) and (%0d == 3))",
		qq.size(), qq[0].size(), qq[1].size(), qq[2].size());
	$display(":assert: ((%0d == 8) and (%0d == 9) and (%0d == 3))", qq[0][1], qq[1][0], qq[2][2]);
end

endmodule
