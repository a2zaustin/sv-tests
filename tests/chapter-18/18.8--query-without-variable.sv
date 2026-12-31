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
:name: random_18_8_query_without_variable
:description: rand_mode() without an argument must name a random variable
:should_fail_because: the mode of a whole object cannot be queried
:tags: 18.8
:unsynthesizable: 1
*/
class item;
  rand int x;
endclass

module top;
  item o = new;
  int mode;

  initial mode = o.rand_mode();
endmodule
