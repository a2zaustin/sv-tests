// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/778
// Based on https://github.com/aionhw/xezim/issues/3008
// Based on https://github.com/aionhw/xezim/issues/1359


/*
:name: type_use_before_declaration_inv
:description: a user-defined type shall be declared before it is referenced
:should_fail_because: word_t is referenced before its declaration
:tags: 6.18
*/
module top;
  struct { word_t w; } s;
  typedef int word_t;
endmodule
