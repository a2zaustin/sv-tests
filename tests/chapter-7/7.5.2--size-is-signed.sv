// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/280


/*
:name: array_size_is_signed
:description: size methods return a signed int
:tags: 7.5.2 7.9.1 7.10.2.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int d[];
int q[$];
int a[int];
int n = 0;

initial begin
	$display(":assert: (%0d == 1)", d.size() - 1 < 0);
	$display(":assert: (%0d == 1)", q.size() - 1 < 0);
	$display(":assert: (%0d == 1)", a.num() - 1 < 0);
	for (int i = 0; i < q.size() - 1 && n < 5; i++)
		n++;
	$display(":assert: (%0d == 0)", n);
end

endmodule
