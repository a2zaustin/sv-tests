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
:name: define_actual_with_commas
:description: commas inside parentheses, braces or a string do not separate actual arguments
:tags: 22.5.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`define FIRST(x, y) x
`define SECOND(x, y) y

module top;
  string s;

  function automatic int sum(int a, int b);
    return a + b;
  endfunction

  initial begin
    s = `FIRST("a,b)", 0);
    $display(":assert: ('%s' == 'a,b)')", s);
    $display(":assert: (%0d == 7)", `FIRST(sum(3, 4), 0));
    $display(":assert: (%0d == 258)", `FIRST({8'd1, 8'd2}, 0));
    $display(":assert: (%0d == 9)", `SECOND((1, 2), 9));
  end
endmodule
