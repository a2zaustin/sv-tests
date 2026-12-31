// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/115


/*
:name: define_one_empty_actual
:description: empty parentheses supply one empty actual argument to a macro with one formal argument
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define IGNORE(prefix) 1
`define QUOTE(x) `"x`"

module top;
  string s;

  initial begin
    s = `QUOTE();
    $display(":assert: (%0d == 1)", `IGNORE());
    $display(":assert: (%0d == 0)", s.len());
  end
endmodule
