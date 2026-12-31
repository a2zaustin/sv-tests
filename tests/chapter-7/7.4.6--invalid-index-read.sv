// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1879
// Based on https://github.com/aionhw/xezim/issues/1882


/*
:name: array_invalid_index_read
:description: reading an array with an unknown or out-of-range index returns the default of the element type
:tags: 7.4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

logic [7:0] l[0:3] = '{default: 8'h11};
bit [7:0] b[0:3] = '{default: 8'h11};
string s[2] = '{"a", "b"};
int m[2][2] = '{default: 1};
integer k;

task check(input integer i);
	$display(":assert: ('%b' == 'xxxxxxxx')", l[i]);
	$display(":assert: ('%b' == '00000000')", b[i]);
	$display(":assert: (%0d == 1)", s[i] == "");
	$display(":assert: ((%0d == 0) and (%0d == 0))", m[i][0], m[0][i]);
endtask

initial begin
	k = 'x;
	check(k);
	check(4);
	check(-1);
end

endmodule
