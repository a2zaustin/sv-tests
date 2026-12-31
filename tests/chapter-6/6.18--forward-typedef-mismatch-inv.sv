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
:name: forward_typedef_mismatch_inv
:description: the definition of a forward typedef shall conform to its basic data type
:should_fail_because: the type is forward declared as an enum but defined as a structure
:tags: 6.18
*/
module top;
  typedef enum thing_t;
  typedef struct packed { logic a; } thing_t;
  thing_t v;
endmodule
