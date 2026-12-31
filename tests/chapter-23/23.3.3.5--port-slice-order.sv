// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/358
// Based on https://github.com/aionhw/xezim-core/issues/88
// Based on https://github.com/aionhw/xezim-core/issues/266


/*
:name: c_unpacked_port_slice_order
:description: unpacked array ports connected to slices and arrays with other ranges
:tags: 23.3.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub #(parameter int N = 2) (
	input logic [7:0] a[0:N-1],
	input logic [7:0] b[1:N],
	output logic [7:0] o[N-1:0]
);

assign o = a;

endmodule

module top;

localparam int N = 2;

logic [7:0] x[0:3] = '{10, 11, 12, 13};
logic [7:0] y[0:1] = '{20, 21};
logic [7:0] r[0:1];

sub #(.N(N)) u(.a(x[1:N]), .b(y), .o(r));

initial begin
	#1;
	$display(":assert: ((%0d == 11) and (%0d == 12))", u.a[0], u.a[1]);
	$display(":assert: ((%0d == 20) and (%0d == 21))", u.b[1], u.b[2]);
	$display(":assert: ((%0d == 11) and (%0d == 12))", r[0], r[1]);
end

endmodule
