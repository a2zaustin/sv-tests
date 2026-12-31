// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_timescale_unit.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: nested_module_inherits_time_unit
:description: a nested module without a time unit inherits it from the enclosing module, not from the timescale directive
:tags: 3.14.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/1ns
module top;
  timeunit 10ns;
  timeprecision 1ns;

  bit done;
  realtime t;

  module nested (output bit d);
    initial #3 d = 1;
  endmodule

  nested u (.d(done));

  initial begin
    wait (done);
    t = $realtime;
  end

  initial begin
    #5;
    $display(":assert: (%0.2f == 3)", t);
  end
endmodule
