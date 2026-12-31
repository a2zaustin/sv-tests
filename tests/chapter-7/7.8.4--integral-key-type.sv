// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/464
// Based on https://github.com/aionhw/xezim/issues/3229


/*
:name: assoc_integral_key_type
:description: integral indexes are converted to the index type and ordered by it
:tags: 7.8.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int b[2][int];
int m[bit [64:0]];
bit [31:0] u = 32'hffff_fffd;
int k;
bit [64:0] w;
int sum = 0;

initial begin
	b[1][2] = 20;
	b[1][-3] = 30;
	$display(":assert: ((%0d == 1) and (%0d == 30))", b[1].exists(u), b[1][u]);
	b[1][u] = 31;
	$display(":assert: ((%0d == 2) and (%0d == 0))", b[1].num(), b[0].num());
	void'(b[1].first(k));
	$display(":assert: (%0d == -3)", k);
	void'(b[1].last(k));
	$display(":assert: (%0d == 2)", k);

	m[65'h1_0000_0000_0000_0005] = 7;
	m[65'h5] = 8;
	void'(m.first(w));
	$display(":assert: ('%h' == '00000000000000005')", w);
	void'(m.next(w));
	$display(":assert: ('%h' == '10000000000000005')", w);
	$display(":assert: (%0d == 0)", m.next(w));
	foreach (m[i])
		sum += m[i];
	$display(":assert: (%0d == 15)", sum);
end

endmodule
