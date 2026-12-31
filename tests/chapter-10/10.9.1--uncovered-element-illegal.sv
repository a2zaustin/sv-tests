// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1360
// Based on https://github.com/aionhw/xezim/issues/1874


/*
:name: array_pattern_uncovered_element_illegal
:description: array assignment pattern that leaves an element without a value
:should_fail_because: element 1 is not covered by the array assignment pattern
:tags: 10.9.1
*/
module top;
  int a[3];
  initial a = '{0: 1, 2: 5};
endmodule
