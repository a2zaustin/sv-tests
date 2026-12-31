// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1665


/*
:name: sort_associative_array
:description: ordering method called on an associative array
:should_fail_because: array ordering methods cannot be used with associative arrays
:tags: 7.12.2
*/
module top;

int a[int];

initial a.sort();

endmodule
