// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1694


/*
:name: sscanf_time
:description: %t scales the value with $timeformat
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 1ns/100ps

module top;
  int n;
  real t;

  initial begin
    $timeformat(-3, 2, " ms", 10);
    n = $sscanf("10.345", "%t", t);
    $display(":assert: (%0d == 1)", n);
    $display(":assert: (%f == 10350000.0)", t);
  end
endmodule
