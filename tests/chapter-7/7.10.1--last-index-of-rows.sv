// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1493
// Based on https://github.com/aionhw/xezim/issues/683
// Based on https://github.com/aionhw/xezim/issues/881


/*
:name: queue_last_index_of_rows
:description: $ as an index of nested queues and of queues of objects
:tags: 7.10.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef int pair_t[2];

class item;
	int flags;
endclass

class list;
	item items[$];
endclass

pair_t q[$];
int n[$][$];
list l = new;
item it;

initial begin
	q.push_back('{1, 2});
	q.push_back('{3, 4});
	$display(":assert: ((%0d == 4) and (%0d == 1))", q[$][1], q[$-1][0]);
	q[$][0] = 9;
	$display(":assert: ((%0d == 1) and (%0d == 9))", q[0][0], q[1][0]);

	// each $ belongs to the queue it indexes
	n.push_back('{5, 6, 7});
	n.push_back('{8});
	$display(":assert: ((%0d == 8) and (%0d == 7))", n[$][$], n[0][$]);

	repeat (2) begin
		it = new;
		l.items.push_back(it);
	end
	l.items[$].flags = 7;
	$display(":assert: ((%0d == 0) and (%0d == 7))", l.items[0].flags, l.items[1].flags);
end

endmodule
