// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1875


/*
:name: unpacked_concat_size_mismatch_illegal
:description: unpacked array concatenation with too few elements for a fixed-size array
:should_fail_because: the concatenation has two elements but the target array has three
:tags: 10.10
*/
module top;
  int a[3];
  initial a = {32'd1, 32'd2};
endmodule
