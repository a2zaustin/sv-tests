// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from slang (https://github.com/MikePopoloski/slang), tests/unittests/ast/CheckerTests.cpp
// Copyright (c) 2015-2026 Michael Popoloski, MIT license, see tests/LICENSE.slang


/*
:name: checker_free_variables
:description: checker with a free variable
:tags: 17.7
:unsynthesizable: 1
*/
checker observer_model(bit valid, reset);
  default clocking @$global_clock; endclocking
  rand bit flag;
  m1: assume property (reset |=> !flag);
  m2: assume property (!reset && flag |=> flag);
  m3: assume property ($rising_gclk(flag) |-> valid);
endchecker : observer_model

module top;
  bit clk, valid, reset;
  global clocking @(posedge clk); endclocking
  observer_model check(valid, reset);
endmodule
