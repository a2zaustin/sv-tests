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
:name: queue_reference_after_push
:description: a reference follows its queue element when other elements are inserted
:tags: 7.10.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int q[$] = {10, 20, 30};

task automatic update(ref int e);
	q.push_front(5);
	q.push_back(40);
	e = 99;
endtask

initial begin
	update(q[1]);
	$display(":assert: (%0d == 5)", q.size());
	$display(":assert: ((%0d == 5) and (%0d == 10) and (%0d == 99) and (%0d == 30) and (%0d == 40))",
		q[0], q[1], q[2], q[3], q[4]);
end

endmodule
