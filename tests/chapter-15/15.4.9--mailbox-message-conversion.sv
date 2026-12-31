// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2229


/*
:name: mailbox_message_conversion
:description: put to a parameterized mailbox converts the message to the type of the mailbox
:tags: 15.4.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	mailbox #(real) reals = new;
	mailbox #(int) ints = new;
	real r = 0.0;
	int i = 0;
	int k1, k2;

	initial begin
		reals.put(1);
		k1 = reals.try_get(r);
		ints.put(2.5);
		k2 = ints.try_get(i);
		$display(":assert: (%0d > 0 and %0d == 1)", k1, r == 1.0);
		$display(":assert: (%0d > 0 and %0d == 3)", k2, i);
	end
endmodule
