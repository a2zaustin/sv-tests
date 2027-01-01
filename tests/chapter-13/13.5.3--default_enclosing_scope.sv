// SPDX-License-Identifier: ISC

/*
:name: default_enclosing_scope
:description: A default expression resolves a shadowed name in the enclosing scope
:tags: 13.5.3
:type: elaboration
*/
module top;
	localparam int x = 10;
	function automatic int add(int x, int y = x);
		return x + y;
	endfunction

	if (add(5) != 15) $error("default used formal instead of enclosing x");
endmodule
