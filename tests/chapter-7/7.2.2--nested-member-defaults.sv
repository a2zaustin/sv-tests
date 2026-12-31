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
:name: struct_nested_member_defaults
:description: member default values in nested structures, arrays of structures and with an explicit initializer
:tags: 7.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct {
	int a = 42;
	int b;
} in_t;

typedef struct {
	in_t in;
	int c = 7;
	int d[2] = '{1, 2};
} out_t;

out_t one;
out_t arr[2];
// an explicit initializer replaces the defaults of the type
out_t init = '{in: '{a: 10, b: 20}, c: 30, d: '{40, 50}};

initial begin
	$display(":assert: ((%0d == 42) and (%0d == 0) and (%0d == 7) and (%0d == 1) and (%0d == 2))",
		one.in.a, one.in.b, one.c, one.d[0], one.d[1]);
	$display(":assert: ((%0d == 42) and (%0d == 0) and (%0d == 7) and (%0d == 1) and (%0d == 2))",
		arr[1].in.a, arr[1].in.b, arr[1].c, arr[1].d[0], arr[1].d[1]);
	$display(":assert: ((%0d == 10) and (%0d == 20) and (%0d == 30) and (%0d == 40) and (%0d == 50))",
		init.in.a, init.in.b, init.c, init.d[0], init.d[1]);
end

endmodule
