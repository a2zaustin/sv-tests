// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1665


/*
:name: reduction_result_width
:description: the result of a reduction has the type of the element or of the with expression
:tags: 7.12.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

byte b[] = '{100, 100, 100};
byte n[] = '{-1, -2};
bit f[4] = '{1, 1, 0, 1};
logic [7:0] m[2][2] = '{'{5, 10}, '{15, 20}};
int y;

initial begin
	y = b.sum;					// 300 in 8 bits
	$display(":assert: (%0d == 44)", y);
	y = b.sum with (int'(item));
	$display(":assert: (%0d == 300)", y);
	y = b.product with (int'(item));
	$display(":assert: (%0d == 1000000)", y);
	y = n.sum;
	$display(":assert: (%0d == -3)", y);
	y = f.sum;					// 3 in 1 bit
	$display(":assert: (%0d == 1)", y);
	y = f.sum with (int'(item));
	$display(":assert: (%0d == 3)", y);
	y = m.sum with (item.sum with (item));
	$display(":assert: (%0d == 50)", y);
end

endmodule
