// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1661


/*
:name: packed_union_member_size_mismatch
:description: members of a packed union have different sizes
:should_fail_because: all members of a packed union shall be the same size
:tags: 7.3.1
*/
module top;

union packed {
	bit [7:0] a;
	bit [3:0] b;
} u;

endmodule
