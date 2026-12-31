// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1662


/*
:name: dynamic_array_new_copy_source
:description: new[] with a fixed, shorter or longer source array
:tags: 7.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int f[5:2] = '{10, 20, 30, 40};
int d[];
logic [7:0] x[];

initial begin
	d = new[4](f);
	$display(":assert: ((%0d == 10) and (%0d == 20) and (%0d == 30) and (%0d == 40))",
		d[0], d[1], d[2], d[3]);
	d = new[6](d);
	$display(":assert: ((%0d == 6) and (%0d == 10) and (%0d == 40) and (%0d == 0) and (%0d == 0))",
		d.size(), d[0], d[3], d[4], d[5]);
	d = new[2](d);
	$display(":assert: ((%0d == 2) and (%0d == 10) and (%0d == 20))", d.size(), d[0], d[1]);
	// without a source the elements have their default value
	x = new[2];
	$display(":assert: ('%b' == 'xxxxxxxx')", x[1]);
end

endmodule
