// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/632


/*
:name: pathpulse_bit_select
:description: a pathpulse specparam whose terminals are bit-selects
:tags: 30.7.1
:unsynthesizable: 1
*/
module top(input [1:0] a, output [1:0] q);
  assign q = a;
  specify
    (a[0] => q[0]) = 5;
    (a[1] => q[1]) = 5;
    specparam PATHPULSE$a[0]$q[0] = (2, 4);
    specparam PATHPULSE$ = 3;
  endspecify
endmodule
