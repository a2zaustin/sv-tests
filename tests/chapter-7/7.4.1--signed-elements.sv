// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2662
// Based on https://github.com/aionhw/xezim/issues/1312


/*
:name: packed_array_signed_elements
:description: elements of a packed array are signed only when they have a named signed type
:tags: 7.4.1
:type: simulation elaboration parsing
*/
module top;

typedef logic signed [3:0] nib_t;

nib_t [1:0] p;
nib_t [1:0] a[2];
logic signed [1:0][3:0] s;
int i = 1;
int r;

initial begin
	p = 8'hf3;
	a[1] = 8'hf3;
	s = 8'hf3;

	r = p[1];
	$display(":assert: (%0d == -1)", r);
	r = a[i][1];
	$display(":assert: (%0d == -1)", r);
	// the array as a whole is signed, its elements are not
	r = s[1];
	$display(":assert: (%0d == 15)", r);
	r = s;
	$display(":assert: (%0d == -13)", r);
end

endmodule
