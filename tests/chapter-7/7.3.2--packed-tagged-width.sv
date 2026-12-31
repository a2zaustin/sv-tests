// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1661


/*
:name: packed_tagged_union_width
:description: size and member placement of packed tagged unions
:tags: 7.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef union tagged packed {
	void Idle;
	bit [7:0] A;
} two_t;

typedef union tagged packed {
	void Idle;
	bit [7:0] A;
	bit [7:0] B;
} three_t;

typedef union tagged packed {
	void Idle;
	bit [7:0] A;
	bit [7:0] B;
	bit [7:0] C;
	bit [3:0] D;
} five_t;

three_t u;
bit [9:0] v;

initial begin
	// widest member plus the minimum number of tag bits
	$display(":assert: (%0d == 9)", $bits(two_t));
	$display(":assert: (%0d == 10)", $bits(three_t));
	$display(":assert: (%0d == 11)", $bits(five_t));
	u = tagged B (8'h5a);
	v = u;
	// the member bits are right-justified
	$display(":assert: ('%h' == '5a')", v[7:0]);
	$display(":assert: ('%h' == '5a')", u.B);
end

endmodule
