// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/454


/*
:name: random_18_5_14_soft_if
:description: soft cannot be applied to an if constraint
:should_fail_because: soft is only allowed on an expression or a distribution
:tags: 18.5.14
:unsynthesizable: 1
*/
class item;
  rand int x;
  constraint c { soft if (x > 0) { x < 10; } }
endclass

module top;
  item o = new;
endmodule
