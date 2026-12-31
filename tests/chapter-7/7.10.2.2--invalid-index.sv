// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1663


/*
:name: queue_insert_delete_invalid_index
:description: insert() and delete() with an invalid index have no effect
:tags: 7.10.2.2 7.10.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int q[$] = {1, 2, 3};
integer k;

initial begin
	k = 'x;
	q.insert(k, 9);
	q.delete(k);
	k = -1;
	q.insert(k, 9);
	q.delete(k);
	k = 4;
	q.insert(k, 9);
	k = 3;
	q.delete(k);
	$display(":assert: ((%0d == 3) and (%0d == 1) and (%0d == 2) and (%0d == 3))",
		q.size(), q[0], q[1], q[2]);
	// an index equal to the size appends
	q.insert(k, 4);
	$display(":assert: ((%0d == 4) and (%0d == 4))", q.size(), q[3]);
end

endmodule
