// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/410


/*
:name: final_delay_fail
:description: delay control in the action of an assertion in a final procedure
:should_fail_because: a final procedure cannot contain a delay control
:tags: 9.2.3
:unsynthesizable: 1
*/
module top;
	int a = 0;

	final assert (a == 0) #1 a = 1;
endmodule
