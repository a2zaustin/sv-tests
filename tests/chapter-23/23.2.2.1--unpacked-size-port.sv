// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/657


/*
:name: c_non_ansi_unpacked_size_port
:description: non-ANSI port declaration with an unpacked size dimension
:tags: 23.2.2.1
*/
module sub(a, y);
	input a[4];
	output [3:0] y;

	assign y = {a[0], a[1], a[2], a[3]};
endmodule

module top(input logic a[4], output logic [3:0] y);

sub u(.a(a), .y(y));

endmodule
