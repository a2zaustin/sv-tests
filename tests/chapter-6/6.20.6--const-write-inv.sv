// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: const_write_inv
:description: a const variable cannot be assigned after its declaration
:should_fail_because: a const variable is assigned in a procedural block
:tags: 6.20.6
*/
module top;
  const int c = 1;
  initial c = 2;
endmodule
