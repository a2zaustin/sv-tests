// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/777
// Based on https://github.com/aionhw/xezim/issues/780


/*
:name: locator_associative_keys
:description: index locator methods on associative arrays return keys of the index type
:tags: 7.12.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int a[string];
int n[int];
int m[string][int];
string sk[$];
int ik[$];

initial begin
	a["x"] = 7;
	a["y"] = 1;
	a["z"] = 9;
	sk = a.find_index with (item > 5);
	sk.sort();
	$display(":assert: ((%0d == 2) and ('%s' == 'x') and ('%s' == 'z'))", sk.size(), sk[0], sk[1]);

	n[-5] = 7;
	n[3] = 1;
	ik = n.find_index with (item > 5);
	$display(":assert: ((%0d == 1) and (%0d == -5))", ik.size(), ik[0]);

	m["a"][3] = 1;
	m["a"][8] = 4;
	ik = m["a"].find_index with (item > 1);
	$display(":assert: ((%0d == 1) and (%0d == 8))", ik.size(), ik[0]);
end

endmodule
