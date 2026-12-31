// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1540
// Based on https://github.com/aionhw/xezim/issues/2720


/*
:name: queue_slice_bounds
:description: queue slices with unknown and out-of-range bounds and equality of slices
:tags: 7.10.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

class holder;
	int q[$] = {4, 5, 6};
endclass

holder h = new;
int q[$] = {0, 1, 2, 3};
int r[$];
integer k;

initial begin
	k = 'x;
	r = q[k:2];
	$display(":assert: (%0d == 0)", r.size());
	r = q[1:k];
	$display(":assert: (%0d == 0)", r.size());
	k = 9;
	r = q[k:k];
	$display(":assert: (%0d == 0)", r.size());
	k = -1;
	r = q[k:k];
	$display(":assert: (%0d == 0)", r.size());
	r = q[$-1:$];
	$display(":assert: ((%0d == 2) and (%0d == 2) and (%0d == 3))", r.size(), r[0], r[1]);
	$display(":assert: ((%0d == 1) and (%0d == 0))", q[2:3] == r, q[1:2] == r);
	r = h.q[1:2];
	$display(":assert: ((%0d == 2) and (%0d == 5) and (%0d == 6))", r.size(), r[0], r[1]);
end

endmodule
