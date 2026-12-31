// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/117


/*
:name: implicit_event_white_space
:description: implicit event control with white space next to the asterisk
:tags: 9.4.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	logic a = 0;
	logic x, y, z;

	always @(* ) x = a;
	always @( *) y = a;
	always @( * ) z = a;

	initial #1 a = 1;

	initial begin
		#3;
		$display(":assert: ('%b%b%b' == '111')", x, y, z);
	end
endmodule
