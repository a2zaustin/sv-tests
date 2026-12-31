// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/775
// Based on https://github.com/aionhw/xezim/issues/781
// Based on https://github.com/aionhw/xezim/issues/2657


/*
:name: assoc_string_key_order
:description: string keys are kept unchanged and ordered lexicographically
:tags: 7.8.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int a[string];
string k;
string r = "";

initial begin
	a["x[1]"] = 3;
	a["9"] = 1;
	a["a long key"] = 5;
	a["10"] = 2;
	a[""] = 4;
	$display(":assert: (%0d == 5)", a.num());
	if (a.first(k))
		do
			r = {r, k, "|"};
		while (a.next(k));
	$display(":assert: ('%s' == '|10|9|a long key|x[1]|')", r);
	$display(":assert: ((%0d == 3) and (%0d == 5) and (%0d == 4))",
		a["x[1]"], a["a long key"], a[""]);
	a.delete("9");
	$display(":assert: ((%0d == 0) and (%0d == 1))", a.exists("9"), a.exists("10"));
end

endmodule
