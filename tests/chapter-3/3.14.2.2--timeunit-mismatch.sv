// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_time_timeunit.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: timeunit_mismatch
:description: a repeated timeunit declaration has a different value
:should_fail_because: a repeated timeunit declaration shall match the previous declaration in the same time scope
:tags: 3.14.2.2
*/
module top;
  timeunit 1ns;
  timeprecision 1ps;
  logic a;
  timeunit 10ns;
endmodule
