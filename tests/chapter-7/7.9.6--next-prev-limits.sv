// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c07_agg.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim
//
// SPDX-License-Identifier: Apache-2.0


/*
:name: assoc_next_prev_limits
:description: next() and prev() from the last, first and nonexistent indexes
:tags: 7.9.6 7.9.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int aa[string];
string k;
int rc;

initial begin
	aa["a"] = 1;
	aa["c"] = 3;

	// no such entry: returns 0 and keeps the argument
	k = "c";
	rc = aa.next(k);
	$display(":assert: ((%0d == 0) and ('%s' == 'c'))", rc, k);
	k = "a";
	rc = aa.prev(k);
	$display(":assert: ((%0d == 0) and ('%s' == 'a'))", rc, k);

	// the starting index does not have to exist
	k = "b";
	rc = aa.next(k);
	$display(":assert: ((%0d == 1) and ('%s' == 'c'))", rc, k);
	k = "b";
	rc = aa.prev(k);
	$display(":assert: ((%0d == 1) and ('%s' == 'a'))", rc, k);
end

endmodule
