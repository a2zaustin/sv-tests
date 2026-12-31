// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_mailbox_concurrent.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: mailbox_bounded_put
:description: put to a full bounded mailbox blocks and try_put to it returns zero
:tags: 15.4.3 15.4.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	mailbox #(int) mb = new(1);
	int r = -1;
	int cnt = -1;
	int tput = -1;
	int v = -1;
	int w = -1;

	initial begin
		mb.put(1);
		r = mb.try_put(2);
		cnt = mb.num();
		mb.put(3);
		tput = $time;
	end

	initial begin
		#7 mb.get(v);
		#1 mb.get(w);
	end

	initial begin
		#20;
		$display(":assert: (%0d == 0)", r);
		$display(":assert: (%0d == 1)", cnt);
		$display(":assert: (%0d == 7)", tput);
		$display(":assert: (%0d == 1)", v);
		$display(":assert: (%0d == 3)", w);
	end
endmodule
