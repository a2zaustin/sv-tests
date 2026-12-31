// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1329
// Based on https://github.com/aionhw/xezim/issues/2158


/*
:name: timeformat_scaling
:description: %t scales from the unit of the calling module to the $timeformat unit
:tags: 20.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child;
  timeunit 1ps;
  timeprecision 1ps;

  initial #2 $display(":assert: ('%0t' == '5.00 ns')", 5000);
endmodule

module top;
  timeunit 1us;
  timeprecision 1ps;

  child u();

  initial begin
    $timeformat(-9, 2, " ns", 12);
    #1.25;
    $display(":assert: ('%0t' == '1250.00 ns')", $realtime);
    $display(":assert: ('%0t' == '3000.00 ns')", 3);
  end
endmodule
