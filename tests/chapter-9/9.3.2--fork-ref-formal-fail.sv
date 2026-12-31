// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/448


/*
:name: fork_ref_formal_fail
:description: ref argument used in a fork-join_none block
:should_fail_because: a ref argument cannot be used in a fork-join_none block except in the initialization of its variables
:tags: 9.3.2
:unsynthesizable: 1
*/
module top;
	int v;

	task automatic show(ref int value);
		fork
			$display("%0d", (value));
		join_none
	endtask

	initial show(v);
endmodule
