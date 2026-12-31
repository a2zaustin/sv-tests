// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/328
// Based on https://github.com/aionhw/xezim/issues/337
// Based on https://github.com/aionhw/xezim/issues/2415


/*
:name: assoc_nested_allocation
:description: a write through several associative dimensions allocates every level
:tags: 7.8.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int v[2][string][string];
int d[][string];
int p[int][int][int];
int x;

initial begin
	v[0]["A"]["B"] = 7;
	$display(":assert: ((%0d == 1) and (%0d == 1) and (%0d == 0))",
		v[0].num(), v[0]["A"].num(), v[1].num());
	$display(":assert: (%0d == 7)", v[0]["A"]["B"]);
	// a read allocates nothing
	x = v[0]["Z"]["Y"];
	$display(":assert: ((%0d == 0) and (%0d == 1))", x, v[0].num());

	d = new[2];
	d[1]["k"] = 3;
	$display(":assert: ((%0d == 0) and (%0d == 1) and (%0d == 3))",
		d[0].num(), d[1].num(), d[1]["k"]);

	p[2][1][3] = 4;
	p[2][1][5] = 6;
	$display(":assert: ((%0d == 1) and (%0d == 1) and (%0d == 2) and (%0d == 6))",
		p.num(), p[2].num(), p[2][1].num(), p[2][1][5]);
end

endmodule
