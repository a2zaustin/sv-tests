// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1803


/*
:name: packed_struct_signed_member
:description: members of a packed structure keep the signedness of their type
:tags: 7.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct packed {
	byte hi;
	bit [7:0] lo;
} pk_t;

pk_t v;
pk_t a[2];
pk_t q[$];
int x;

initial begin
	v = 16'h8080;
	a[1] = v;
	q.push_back(v);

	x = v.hi;
	$display(":assert: (%0d == -128)", x);
	x = v.lo;
	$display(":assert: (%0d == 128)", x);
	x = a[1].hi;
	$display(":assert: (%0d == -128)", x);
	x = q[0].hi;
	$display(":assert: (%0d == -128)", x);
	// the structure itself is unsigned
	x = v;
	$display(":assert: (%0d == 32896)", x);
end

endmodule
