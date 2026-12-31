// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2667
// Based on https://github.com/aionhw/xezim/issues/1901


/*
:name: array_actuals_by_position
:description: fixed-size and dynamic array formals with rows, slices and queues as actuals
:tags: 7.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

localparam int N = 3;

int f[4:2] = '{1, 2, 3};
int rows[$][3];
int q[$] = {7, 8};

function automatic int digits(input int x[]);
	digits = 0;
	foreach (x[i])
		digits = digits * 10 + x[i];
endfunction

function automatic int ends(input int x[N]);
	return x[0] * 10 + x[2];
endfunction

function automatic void fill(output int x[N]);
	x = '{9, 8, 7};
endfunction

initial begin
	rows.push_back('{4, 5, 6});
	$display(":assert: (%0d == 123)", digits(f));
	$display(":assert: (%0d == 23)", digits(f[3:2]));
	$display(":assert: (%0d == 456)", digits(rows[0]));
	$display(":assert: (%0d == 78)", digits(q));
	$display(":assert: ((%0d == 13) and (%0d == 46))", ends(f), ends(rows[0]));
	fill(f);
	$display(":assert: ((%0d == 9) and (%0d == 8) and (%0d == 7))", f[4], f[3], f[2]);
end

endmodule
