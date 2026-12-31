// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2092


/*
:name: mailbox_try_get_type
:description: try_get returns zero on an empty mailbox and a negative value on a type mismatch
:tags: 15.4.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	mailbox mb = new;
	mailbox mb2 = new;
	int k = -1;
	string s;
	int r_empty, r_type, r_ok;

	initial begin
		int i;
		i = 5;
		r_empty = mb.try_get(k);
		mb.put(i);
		r_type = mb.try_get(s);
		mb2.put(i);
		r_ok = mb2.try_get(k);
		$display(":assert: (%0d == 0)", r_empty);
		$display(":assert: (%0d < 0)", r_type);
		$display(":assert: (%0d > 0)", r_ok);
		$display(":assert: (%0d == 5)", k);
	end
endmodule
