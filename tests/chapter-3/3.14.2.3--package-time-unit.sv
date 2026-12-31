// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/807
// Based on https://github.com/aionhw/xezim/issues/728


/*
:name: package_time_unit
:description: delays and time literals in a package task use the time unit of the package, not of the caller
:tags: 3.14.2.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  timeunit 1ns;
  timeprecision 1ps;

  task automatic pause();
    realtime d;
    d = 2ns;
    #d;
    #3;
  endtask
endpackage

module top;
  timeunit 1ps;
  timeprecision 1ps;

  initial begin
    p::pause();
    $display(":assert: (%0.0f == 5000)", $realtime);
  end
endmodule
