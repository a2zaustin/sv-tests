// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1665


/*
:name: array_iterator_scope
:description: a named iterator hides an outer variable only inside the with clause
:tags: 7.12.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int x = 999;
int limit = 4;
int a[$] = {4, 5, 6};
int r[$];

initial begin
	r = a.find(x) with (x > limit);
	$display(":assert: ((%0d == 2) and (%0d == 5) and (%0d == 6))", r.size(), r[0], r[1]);
	$display(":assert: (%0d == 999)", x);
	r = a.find(y) with (y.index == 0 || y == 6);
	$display(":assert: ((%0d == 2) and (%0d == 4) and (%0d == 6))", r.size(), r[0], r[1]);
	r = a.find(y) with (y + x == 1004);
	$display(":assert: ((%0d == 1) and (%0d == 5))", r.size(), r[0]);
end

endmodule
