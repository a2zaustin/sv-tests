// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1341


/*
:name: untyped_assignment_pattern_operand_illegal
:description: untyped assignment pattern as an operand of an equality operator
:should_fail_because: an assignment pattern without a type is only allowed in an assignment-like context
:tags: 10.9
*/
module top;
  int a[2] = '{1, 2};
  bit r;
  initial r = (a == '{1, 2});
endmodule
