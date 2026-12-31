// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1338


/*
:name: define_stringify_macro_chain
:description: macros embedded in a stringified region are expanded through several levels
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define ROOT top
`define INST `ROOT.u0
`define STR(p) `"p`"

module top;
  string s;

  initial begin
    s = `STR(`INST.x);
    $display(":assert: ('%s' == 'top.u0.x')", s);
    $display(":assert: (%0d == 8)", s.len());
  end
endmodule
