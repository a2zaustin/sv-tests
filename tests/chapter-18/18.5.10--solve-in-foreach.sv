// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1352


/*
:name: random_18_5_10_solve_in_foreach
:description: solve-before is a constraint block item and cannot appear in a foreach constraint
:should_fail_because: solve-before is not a constraint expression
:tags: 18.5.10
:unsynthesizable: 1
*/
class item;
  rand bit [3:0] a[4], b[4];
  constraint c {
    foreach (a[i]) {
      solve a[i] before b[i];
    }
  }
endclass

module top;
  item o = new;
endmodule
