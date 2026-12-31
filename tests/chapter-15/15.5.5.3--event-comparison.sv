// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1265


/*
:name: event_comparison
:description: event properties compare by the synchronization object they refer to
:tags: 15.5.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class holder;
	event ev;
endclass

module top;
	holder x, y;

	initial begin
		x = new;
		y = new;
		$display(":assert: (%0d == 0)", x.ev == y.ev);
		$display(":assert: (%0d == 1)", x.ev != y.ev);
		x.ev = y.ev;
		$display(":assert: (%0d == 1)", x.ev == y.ev);
		x.ev = null;
		$display(":assert: (%0d == 1)", x.ev == null);
		$display(":assert: (%0d == 0)", y.ev == null);
	end
endmodule
