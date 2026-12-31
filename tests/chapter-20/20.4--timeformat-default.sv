// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2158


/*
:name: timeformat_default
:description: %t without $timeformat uses the smallest time precision and a width of 20
:tags: 20.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1us/1ns

module top;
  string s;

  initial begin
    #1.5;
    $display(":assert: ('%0t' == '1500')", $realtime);
    $display(":assert: ('%0t' == '2000')", $time);
    s = $sformatf("%t", $realtime);
    $display(":assert: (%0d == 20)", s.len());
  end
endmodule
