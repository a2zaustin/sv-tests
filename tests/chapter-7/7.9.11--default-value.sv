// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1663


/*
:name: assoc_literal_default
:description: default value of an associative array literal is not an entry and is replaced with the array
:tags: 7.9.11
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int a[int] = '{1: 10, default: 99};

initial begin
	$display(":assert: ((%0d == 10) and (%0d == 99))", a[1], a[5]);
	$display(":assert: ((%0d == 1) and (%0d == 0))", a.num(), a.exists(5));
	a[5] = 50;
	$display(":assert: ((%0d == 2) and (%0d == 50))", a.num(), a[5]);
	a = '{2: 20};
	$display(":assert: ((%0d == 1) and (%0d == 20))", a.num(), a[2]);
	$display(":assert: ((%0d == 0) and (%0d == 0))", a[1], a[7]);
end

endmodule
