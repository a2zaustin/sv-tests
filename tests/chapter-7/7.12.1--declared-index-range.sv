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
:name: locator_declared_index_range
:description: index locator methods return the declared indexes of a fixed-size array
:tags: 7.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int f[2:5] = '{10, 20, 30, 40};
int n[-1:1] = '{7, 8, 9};
int i[$];

initial begin
	i = f.find_index(x) with (x >= 20);
	i.sort();
	$display(":assert: ((%0d == 3) and (%0d == 3) and (%0d == 4) and (%0d == 5))",
		i.size(), i[0], i[1], i[2]);
	i = f.find_first_index with (item > 10);
	$display(":assert: ((%0d == 1) and (%0d == 3))", i.size(), i[0]);
	i = f.find_last_index with (item < 40);
	$display(":assert: ((%0d == 1) and (%0d == 4))", i.size(), i[0]);
	i = n.find_first_index with (item == 7);
	$display(":assert: ((%0d == 1) and (%0d == -1))", i.size(), i[0]);
	// no match: an empty queue
	i = f.find_first_index with (item > 100);
	$display(":assert: (%0d == 0)", i.size());
end

endmodule
