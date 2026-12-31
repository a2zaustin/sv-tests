// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1349


/*
:name: always_ff_second_writer_fail
:description: variable written by an always_ff and an initial procedure
:should_fail_because: a variable written by an always_ff procedure shall not be written by another process
:tags: 9.2.2.4
:unsynthesizable: 1
*/
module top;
	logic clk = 0;
	logic q;

	initial q = 0;
	always_ff @(posedge clk) q <= ~q;
endmodule
