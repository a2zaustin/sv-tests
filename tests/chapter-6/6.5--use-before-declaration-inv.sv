// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/401
// Based on https://github.com/aionhw/xezim/issues/819
// Based on https://github.com/aionhw/xezim/issues/1350


/*
:name: use_before_declaration_inv
:description: data shall be declared before they are used
:should_fail_because: variable w is used before its declaration
:tags: 6.5
*/
module top;
  logic y;
  always_comb y = w;
  logic w;
endmodule
