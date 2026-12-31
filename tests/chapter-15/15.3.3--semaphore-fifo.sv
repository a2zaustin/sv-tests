// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_semaphore_fifo_block.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: semaphore_fifo
:description: processes blocked on a semaphore obtain keys in arrival order
:tags: 15.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	semaphore sem = new(0);
	int ta = -1;
	int tb = -1;

	initial begin
		#1 sem.get();
		ta = $time;
	end

	initial begin
		#2 sem.get();
		tb = $time;
	end

	initial begin
		#10 sem.put();
		#10 sem.put();
	end

	initial begin
		#30;
		$display(":assert: (%0d == 10)", ta);
		$display(":assert: (%0d == 20)", tb);
	end
endmodule
