// SPDX-License-Identifier: ISC

/*
:name: unresolved_net_inout_drivers
:description: Two instances drive the same user-defined net through inout ports
:tags: 6.6.7
:type: elaboration
:should_fail_because: A net without a resolution function cannot have multiple drivers
*/
nettype real level;

module source(inout level pin);
	assign pin = 1.0;
endmodule

module top;
	level line_net;
	source a(line_net);
	source b(line_net);
endmodule
