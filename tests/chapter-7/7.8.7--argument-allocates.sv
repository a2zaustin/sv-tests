// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2302


/*
:name: assoc_argument_allocates
:description: passing a nonexistent element to a ref or inout argument allocates it
:tags: 7.8.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int a[int];

function automatic void bump(ref int x);
	x++;
endfunction

function automatic void add(inout int x);
	x += 9;
endfunction

initial begin
	bump(a[3]);
	$display(":assert: ((%0d == 1) and (%0d == 1))", a.num(), a[3]);
	add(a[5]);
	$display(":assert: ((%0d == 2) and (%0d == 9))", a.num(), a[5]);
end

endmodule
