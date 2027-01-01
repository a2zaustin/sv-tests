// SPDX-License-Identifier: ISC

/*
:name: interconnect_expression
:description: A generic interconnect cannot be read as a value
:tags: 6.6.8
:type: elaboration
:should_fail_because: An interconnect net is used as an operand of bitwise negation
*/
module source(output wire pin);
	assign pin = 1'b1;
endmodule

module top;
	interconnect link;
	source s(link);
	wire inverted = ~link;
endmodule
