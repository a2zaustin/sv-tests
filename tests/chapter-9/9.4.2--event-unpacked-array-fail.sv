// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1717


/*
:name: event_unpacked_array_fail
:description: event control on a whole unpacked array
:should_fail_because: an event expression shall reduce to a singular value
:tags: 9.4.2
:unsynthesizable: 1
*/
module top;
	int arr [2];
	int n = 0;

	always @(arr) n++;
endmodule
