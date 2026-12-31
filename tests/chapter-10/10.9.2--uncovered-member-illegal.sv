// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1864


/*
:name: structure_pattern_uncovered_member_illegal
:description: structure assignment pattern that leaves a member without a value
:should_fail_because: member b is not covered by the structure assignment pattern
:tags: 10.9.2
*/
module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t s;
  initial s = '{a: 4'ha};
endmodule
