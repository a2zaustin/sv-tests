// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1663
// Based on https://github.com/aionhw/xezim/issues/2911


/*
:name: assoc_unknown_index
:description: an index with x bits writes nothing and reads the default value
:tags: 7.8.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

logic [7:0] a[integer];
int b[integer];
string c[integer];
integer k;

initial begin
	a[0] = 8'h11;
	k = 'x;
	a[k] = 8'h22;
	b[k] = 5;
	$display(":assert: ((%0d == 1) and (%0d == 0))", a.num(), b.num());
	$display(":assert: ('%h' == '11')", a[0]);
	$display(":assert: ('%b' == 'xxxxxxxx')", a[k]);
	// nonexistent entries: default of the element type, nothing is allocated
	$display(":assert: ('%b' == 'xxxxxxxx')", a[7]);
	$display(":assert: ((%0d == 0) and (%0d == 1))", b[7], c[7] == "");
	$display(":assert: ((%0d == 1) and (%0d == 0) and (%0d == 0))", a.num(), b.num(), c.num());
end

endmodule
