// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/615


/*
:name: step_delay
:description: 1step is a delay value equal to the global time precision
:tags: 3.14.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`timescale 10ns/1ns
module top;
  int a, b;
  realtime t1, t2;

  initial begin
    b = 7;
    repeat (10) #1step;
    t1 = $realtime;
    a = #1step b;
    t2 = $realtime;
    $display(":assert: (%0.2f == 1.0)", t1);
    $display(":assert: (%0.2f == 1.1)", t2);
    $display(":assert: (%0d == 7)", a);
  end
endmodule
