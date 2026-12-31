// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3222
// Based on https://github.com/aionhw/xezim/issues/2340


/*
:name: mailbox_get_fork_local
:description: a blocked get in a fork writes the message to a local variable of the enclosing task
:tags: 15.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class consumer;
	mailbox #(string) mb = new;
	string got = "none";

	task run();
		string v = "empty";
		fork
			mb.get(v);
			#4 mb.put("message");
		join
		got = v;
	endtask
endclass

module top;
	consumer c;

	initial begin
		c = new;
		c.run();
	end

	initial begin
		#10;
		$display(":assert: ('%s' == 'message')", c.got);
	end
endmodule
