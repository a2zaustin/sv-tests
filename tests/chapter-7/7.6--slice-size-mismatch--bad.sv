// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/869


/*
:name: array_slice_size_mismatch
:description: array assigned to an indexed slice with a different number of elements
:should_fail_because: the slice has 6 elements and the source array has 5
:tags: 7.6
*/
module top;

int a[8];
int b[5];

initial a[0+:6] = b;

endmodule
