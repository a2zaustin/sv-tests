// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1616


/*
:name: timescale_macro_argument
:description: text macros are expanded in the arguments of a timescale directive
:tags: 22.7
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define PRECISION 1ps
`timescale 1ns/`PRECISION
module top;
  initial begin
    #1.5;
    $display(":assert: (%0.3f == 1.5)", $realtime);
  end
endmodule
