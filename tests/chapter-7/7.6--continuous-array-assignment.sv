// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/668
// Based on https://github.com/aionhw/xezim/issues/730
// Based on https://github.com/aionhw/xezim/issues/2381


/*
:name: array_continuous_assignment
:description: continuous assignment of rows and whole multidimensional arrays
:tags: 7.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

logic [7:0] src[2][3];
logic [7:0] row[3];
logic [7:0] down[2:0];
logic [7:0] all[2][3];

assign row = src[1];
assign down = src[0];
assign all = src;

initial begin
	src = '{'{1, 2, 3}, '{4, 5, 6}};
	#1;
	$display(":assert: ((%0d == 4) and (%0d == 5) and (%0d == 6))", row[0], row[1], row[2]);
	$display(":assert: ((%0d == 1) and (%0d == 2) and (%0d == 3))", down[2], down[1], down[0]);
	$display(":assert: ((%0d == 1) and (%0d == 5))", all[0][0], all[1][1]);
	src[1][2] = 9;
	#1;
	$display(":assert: ((%0d == 9) and (%0d == 9))", row[2], all[1][2]);
end

endmodule
