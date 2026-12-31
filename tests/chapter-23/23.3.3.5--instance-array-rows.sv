// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/629
// Based on https://github.com/aionhw/xezim-core/issues/382


/*
:name: c_instance_array_rows
:description: each instance of an array takes one row of the connected array
:tags: 23.3.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf(input logic [7:0] p[0:1], output logic [15:0] q);

assign q = {p[0], p[1]};

endmodule

module top;

logic [7:0] bus[0:1][7:6];
wire [15:0] q[0:1];

leaf u[0:1](.p(bus), .q(q));

initial begin
	bus[0][7] = 8'h10;
	bus[0][6] = 8'h11;
	bus[1][7] = 8'h20;
	bus[1][6] = 8'h21;
	#1;
	$display(":assert: (('%h' == '1011') and ('%h' == '2021'))", q[0], q[1]);
end

endmodule
