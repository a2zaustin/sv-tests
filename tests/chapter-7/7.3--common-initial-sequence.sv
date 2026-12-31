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
:name: union_common_initial_sequence
:description: inspecting the common initial sequence of structures in an unpacked union
:tags: 7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	int tag;
	int val;
	byte x;
} a_t;

typedef struct {
	int tag;
	int val;
	shortint y[2];
} b_t;

union {
	a_t a;
	b_t b;
} u;

initial begin
	u.a = '{11, 22, 33};
	$display(":assert: ((%0d == 11) and (%0d == 22))", u.b.tag, u.b.val);
	u.b = '{44, 55, '{1, 2}};
	$display(":assert: ((%0d == 44) and (%0d == 55))", u.a.tag, u.a.val);
end

endmodule
