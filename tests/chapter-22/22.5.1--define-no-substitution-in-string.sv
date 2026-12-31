// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/62


/*
:name: define_no_substitution_in_string
:description: macros and formal arguments are not substituted inside an ordinary string literal
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define HI Hello
`define LO "`HI, world"
`define GREET(x) "Hello, x"

module top;
  string direct, nested, formal;

  initial begin
    direct = "`HI, world";
    nested = `LO;
    formal = `GREET(world);
    $display(":assert: (%0d == 10)", direct.len());
    $display(":assert: (%0d == 96)", direct.getc(0));
    $display(":assert: (%0d == 10)", nested.len());
    $display(":assert: (%0d == 96)", nested.getc(0));
    $display(":assert: ('%s' == 'Hello, x')", formal);
  end
endmodule
