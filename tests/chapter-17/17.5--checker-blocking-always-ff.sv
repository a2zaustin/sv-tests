// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2009


/*
:name: checker_blocking_always_ff
:description: a blocking assignment to a checker variable in an always_ff procedure is illegal
:tags: 17.5
:should_fail_because: only nonblocking assignments are allowed in an always_ff procedure of a checker
:unsynthesizable: 1
*/
checker c(event e);
  int n = 0;
  always_ff @e n = n + 1;
endchecker

module top;
  bit clk;
  c c1(posedge clk);
endmodule
