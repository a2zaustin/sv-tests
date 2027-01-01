// SPDX-License-Identifier: ISC

/*
:name: default_formal_reference
:description: An earlier formal is not declared in the enclosing scope
:tags: 13.5.3
:type: elaboration
:should_fail_because: The default expression refers to x, which has no enclosing declaration
*/
module top;
	function automatic int add(int x, int y = x);
		return x + y;
	endfunction

	localparam int result = add(5);
endmodule
