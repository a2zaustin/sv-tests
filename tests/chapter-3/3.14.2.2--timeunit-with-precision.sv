// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_timescale_parse.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: timeunit_with_precision
:description: timeunit with a precision after the slash overrides the timescale directive
:tags: 3.14.2.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ps
module top;
  timeunit 100ns / 10ns;

  initial begin
    #1.26;  // 126 ns, rounded to 130 ns
    $display(":assert: (%0.3f == 1.3)", $realtime);
  end
endmodule
