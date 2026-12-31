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
:name: assoc_narrow_index_argument
:description: traversal method with an argument narrower than the index type returns -1
:tags: 7.9.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

string aa[int];
byte ix;
int status;

initial begin
	aa[1000] = "a";
	status = aa.first(ix);
	$display(":assert: (%0d == -1)", status);
	// the low 8 bits of 1000
	$display(":assert: ('%b' == '11101000')", ix);
end

endmodule
