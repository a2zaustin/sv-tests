// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1716


/*
:name: block_end_name_fail
:description: block with different names at its begin and end
:should_fail_because: the name after end shall be the name of the block
:tags: 9.3.4
:unsynthesizable: 1
*/
module top;
	int a;

	initial begin : first
		a = 1;
	end : second
endmodule
