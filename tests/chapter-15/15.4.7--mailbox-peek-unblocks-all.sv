// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_mailbox.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: mailbox_peek_unblocks_all
:description: one message unblocks every process blocked in peek and stays in the mailbox
:tags: 15.4.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	mailbox #(int) mb = new;
	int a = -1;
	int b = -1;

	initial mb.peek(a);
	initial mb.peek(b);
	initial #5 mb.put(42);

	initial begin
		#10;
		$display(":assert: (%0d == 42)", a);
		$display(":assert: (%0d == 42)", b);
		$display(":assert: (%0d == 1)", mb.num());
	end
endmodule
