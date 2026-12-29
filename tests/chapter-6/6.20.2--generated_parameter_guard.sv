// SPDX-License-Identifier: ISC

/*
:name: generated_parameter_guard
:description: A later loop iteration selects a failing elaboration task
:tags: 6.20.2
:type: elaboration
:should_fail_because: The second instance overrides W to 2 and selects $error
*/
module lane #(parameter int W = 1);
	if (W == 2) $error("unsupported width");
endmodule

module top;
	for (genvar i = 1; i <= 2; i++) begin : lanes
		lane #(.W(i)) u();
	end
endmodule
