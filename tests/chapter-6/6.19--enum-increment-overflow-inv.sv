// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2883


/*
:name: enum_increment_overflow_inv
:description: an automatically incremented enum value shall fit the base type, also in a class
:should_fail_because: the value of LAST is outside of the range of the enum base type
:tags: 6.19
*/
class holder;
  typedef enum logic [1:0] {FIRST = 2, MIDDLE, LAST} state_e;
endclass

module top;
  holder::state_e s;
endmodule
