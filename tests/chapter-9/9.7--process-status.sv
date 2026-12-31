// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1718


/*
:name: process_status
:description: status of a running, waiting, suspended, killed and finished process
:tags: 9.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	std::process p, done, me;
	bit s_run, s_wait, s_susp, s_kill, s_fin;

	initial begin
		p = process::self();
		#20;
	end

	initial done = process::self();

	initial begin
		me = process::self();
		s_run = me.status() == process::RUNNING;
		#1;
		s_fin = done.status() == process::FINISHED;
		s_wait = p.status() == process::WAITING;
		p.suspend();
		#1 s_susp = p.status() == process::SUSPENDED;
		p.resume();
		#1 p.kill();
		#1 s_kill = p.status() == process::KILLED;
	end

	initial begin
		#10;
		$display(":assert: (%0d == 1)", s_run);
		$display(":assert: (%0d == 1)", s_wait);
		$display(":assert: (%0d == 1)", s_susp);
		$display(":assert: (%0d == 1)", s_kill);
		$display(":assert: (%0d == 1)", s_fin);
	end
endmodule
