// SPDX-License-Identifier: ISC

/*
:name: resolved_net_inout_drivers
:description: Two instances drive the same user-defined net through inout ports
:tags: 6.6.7
:type: elaboration
*/
function automatic real sum(input real drivers[]);
	sum = 0.0;
	foreach (drivers[i]) sum += drivers[i];
endfunction

nettype real level with sum;

module source(inout level pin);
	assign pin = 1.0;
endmodule

module top;
	level line_net;
	source a(line_net);
	source b(line_net);
endmodule
