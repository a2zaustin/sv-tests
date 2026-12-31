// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_preproc.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: define_stringify_quotes
:description: escaped quotation marks in a macro body give a string that contains quotation marks
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define msg(x, y) `"x: `\`"y`\`"`"

module top;
  string s;

  initial begin
    s = `msg(left side,right side);
    $display(":assert: ('%s' == 'left side: \"right side\"')", s);
    $display(":assert: (%0d == 23)", s.len());
  end
endmodule
