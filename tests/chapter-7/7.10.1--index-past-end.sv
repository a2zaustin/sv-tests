// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2777
// Based on https://github.com/aionhw/xezim/issues/1353
// Based on https://github.com/aionhw/xezim/issues/948


/*
:name: queue_index_past_end
:description: writing the element after the last one appends, other invalid indexes are ignored
:tags: 7.10.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	int x;
	int y;
} s_t;

int q[$];
s_t r[$];
logic [7:0] l[$];
integer k;

initial begin
	q[0] = 1;
	q[$+1] = 2;
	q[q.size()] = 3;
	k = 7;
	q[k] = 99;
	k = -1;
	q[k] = 99;
	k = 'x;
	q[k] = 99;
	$display(":assert: ((%0d == 3) and (%0d == 1) and (%0d == 2) and (%0d == 3))",
		q.size(), q[0], q[1], q[2]);

	r[0] = '{3, 4};
	$display(":assert: ((%0d == 1) and (%0d == 3) and (%0d == 4))", r.size(), r[0].x, r[0].y);

	// a removed element does not exist any more
	l = {8'h1, 8'h2, 8'h3};
	void'(l.pop_back());
	$display(":assert: ('%b' == 'xxxxxxxx')", l[2]);
	$display(":assert: (%0d == 0)", q[7]);
end

endmodule
