// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/378
// Based on https://github.com/aionhw/xezim/issues/664
// Based on https://github.com/aionhw/xezim/issues/766


/*
:name: constant_packed_array_selects
:description: element and slice selects of packed array parameters in constant expressions
:tags: 7.4.5
:type: simulation elaboration parsing
*/
module sub #(parameter logic [7:0] P = 0) (output logic [7:0] o);

assign o = P;

endmodule

module top;

typedef struct packed {
	logic [3:0] a;
	logic [3:0] b;
} s_t;

localparam logic [3:0][3:0] Q = 16'h4321;
localparam logic [0:3][3:0] R = 16'h4321;
localparam s_t [0:2] S = 24'h123456;

localparam logic [3:0] Q1 = Q[1];
localparam logic [7:0] Q21 = Q[2:1];
localparam logic [7:0] QI = Q[1+:2];
localparam logic [3:0] R0 = R[0];
localparam logic [7:0] R12 = R[1:2];
localparam logic [3:0] S0A = S[0].a;
localparam logic [7:0] S2 = S[2];

logic [7:0] o;

sub #(.P(Q[3:2])) u(.o(o));

initial begin
	#1;
	$display(":assert: (('%h' == '2') and ('%h' == '32') and ('%h' == '32'))", Q1, Q21, QI);
	$display(":assert: (('%h' == '4') and ('%h' == '32'))", R0, R12);
	$display(":assert: (('%h' == '1') and ('%h' == '56'))", S0A, S2);
	$display(":assert: ('%h' == '43')", o);
end

endmodule
