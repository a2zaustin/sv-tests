// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/839


/*
:name: enum_const_variable_inv
:description: a const variable cannot be used for the value of an enum member
:should_fail_because: an enum member value refers to a const variable
:tags: 6.19
*/
module top;
  const int c = 1;
  enum {A = c} v;
endmodule
