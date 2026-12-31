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
:name: disable_function_fail
:description: disable of a function
:should_fail_because: the disable statement cannot be used to disable functions
:tags: 9.6.2
:unsynthesizable: 1
*/
module top;
	function automatic int add(input int x);
		return x + 1;
	endfunction

	initial disable add;
endmodule
