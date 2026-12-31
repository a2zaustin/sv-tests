// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1873


/*
:name: proc_assign_bit_select_illegal
:description: procedural continuous assignment to a bit-select
:should_fail_because: the target of a procedural assign cannot be a bit-select of a variable
:tags: 10.6.1
*/
module top;
  logic [3:0] v;
  initial assign v[0] = 1'b1;
endmodule
