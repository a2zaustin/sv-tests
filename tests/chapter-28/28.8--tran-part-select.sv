// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/828


/*
:name: tran_part_select
:description: a pass switch terminal cannot be a part-select
:tags: 28.8
:should_fail_because: the terminals of a pass switch shall be scalar nets or bit-selects
*/
module top(inout [1:0] a, inout [1:0] b);
  tran t (a[1:0], b[1:0]);
endmodule
