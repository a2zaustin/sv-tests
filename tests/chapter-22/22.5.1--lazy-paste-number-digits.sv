// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/test_rename_complete.cpp
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_paste_number_digits
:description: macro argument pasted onto a based literal as its digits
:tags: 22.5.1
:type: simulation elaboration parsing
*/
`define HEX(N) 8'h``N

module top;
  // same spelling as the digits, must not be referenced by the macro
  logic [7:0] ff;

  initial begin
    ff = 8'd1;
    $display(":assert: (%0d == 255)", `HEX(ff));
    $display(":assert: (%0d == 16)", `HEX(10));
    $display(":assert: (%0d == 1)", ff);
  end
endmodule
