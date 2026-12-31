// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1663
// Based on https://github.com/aionhw/xezim/issues/2004


/*
:name: bounded_queue_discard
:description: elements beyond the bound are discarded after any write to a bounded queue
:tags: 7.10.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef int bq_t[$:2];

bq_t q;
int n[string][$:1];

function automatic bq_t one();
	return {7};
endfunction

initial begin
	q = {1, 2, 3};
	q.push_front(0);
	$display(":assert: ((%0d == 3) and (%0d == 0) and (%0d == 1) and (%0d == 2))",
		q.size(), q[0], q[1], q[2]);
	q.insert(1, 9);
	$display(":assert: ((%0d == 3) and (%0d == 0) and (%0d == 9) and (%0d == 1))",
		q.size(), q[0], q[1], q[2]);
	q = {5, 6, 7, 8, 9};
	$display(":assert: ((%0d == 3) and (%0d == 5) and (%0d == 7))", q.size(), q[0], q[2]);

	n["a"] = {1, 2, 3};
	n["a"].push_back(4);
	$display(":assert: ((%0d == 2) and (%0d == 1) and (%0d == 2))",
		n["a"].size(), n["a"][0], n["a"][1]);

	// the bound is not the size
	q = one();
	$display(":assert: ((%0d == 1) and (%0d == 7))", q.size(), q[0]);
end

endmodule
