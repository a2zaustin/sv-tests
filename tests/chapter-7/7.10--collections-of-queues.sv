// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/12
// Based on https://github.com/aionhw/xezim/issues/765
// Based on https://github.com/aionhw/xezim/issues/820


/*
:name: collections_of_queues
:description: queue methods on queues held in fixed and associative arrays
:tags: 7.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int f[2][$];
int m[int][$];
int x;

initial begin
	f[0] = {1};
	f[1] = {2, 3};
	f[1].push_front(9);
	$display(":assert: ((%0d == 1) and (%0d == 3) and (%0d == 9) and (%0d == 3))",
		f[0].size(), f[1].size(), f[1][0], f[1][2]);

	m[3] = {1, 2, 3, 4};
	x = m[3].pop_front();
	$display(":assert: ((%0d == 1) and (%0d == 3))", x, m[3].size());
	x = m[3].pop_back();
	$display(":assert: ((%0d == 4) and (%0d == 2))", x, m[3].size());
	m[3].delete(0);
	m[3].push_back(7);
	$display(":assert: ((%0d == 2) and (%0d == 3) and (%0d == 7))",
		m[3].size(), m[3][0], m[3][1]);
	$display(":assert: (%0d == 1)", m.num());
end

endmodule
