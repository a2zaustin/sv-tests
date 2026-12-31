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
:name: label_and_block_name_fail
:description: block with a statement label and a block name
:should_fail_because: it is illegal to have both a label before begin and a block name after it
:tags: 9.3.5
:unsynthesizable: 1
*/
module top;
	int a;

	initial begin
		lbl: begin : blk
			a = 1;
		end
	end
endmodule
