// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3140
// Based on https://github.com/aionhw/xezim/issues/3141
// Based on https://github.com/aionhw/xezim/issues/522


/*
:name: constant_unpacked_table
:description: unpacked array parameters read with variable indexes
:tags: 7.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

typedef struct packed {
	logic accept;
	logic [1:0] gpr;
} inner_t;

typedef struct packed {
	logic [7:0] instr;
	inner_t rsp;
} outer_t;

localparam int DOWN [1:0][2:0] = '{'{11, 12, 13}, '{21, 22, 23}};
localparam outer_t TAB [2] = '{'{8'h01, 3'b001}, '{8'h02, 3'b110}};

function automatic int column(int k);
	column = 0;
	for (int i = 0; i < 2; i++)
		column += DOWN[i][k];
endfunction

int row, col;
int val;

always_comb val = DOWN[row][col];

initial begin
	row = 1;
	col = 2;
	#1;
	$display(":assert: (%0d == 11)", val);
	row = 0;
	col = 0;
	#1;
	$display(":assert: (%0d == 23)", val);
	$display(":assert: ((%0d == 32) and (%0d == 36))", column(2), column(0));
	row = 1;
	$display(":assert: (('%b' == '1') and ('%b' == '10'))",
		TAB[row].rsp.accept, TAB[row].rsp.gpr);
	$display(":assert: (%0d == 1)", $bits(TAB[row].rsp.accept));
end

endmodule
