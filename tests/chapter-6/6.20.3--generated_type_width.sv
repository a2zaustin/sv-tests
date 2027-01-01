// SPDX-License-Identifier: ISC

/*
:name: generated_type_width
:description: Each generated instance uses its own packed type and value parameters
:tags: 6.20.3
:type: elaboration
*/
package widths;
	typedef logic [2:0] word_t;
endpackage

module leaf #(parameter type T = logic, parameter int N = 1, Expected = 1);
	T [N-1:0] data;
	if ($bits(data) != Expected) $error("wrong specialized width");
endmodule

module top;
	for (genvar i = 1; i <= 2; i++) begin : lane
		leaf #(.T(widths::word_t), .N(i), .Expected(3*i)) u();
	end
endmodule
