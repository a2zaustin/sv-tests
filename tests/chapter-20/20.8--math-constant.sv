// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1089


/*
:name: math_constant
:description: real math functions in constant expressions
:tags: 20.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  localparam real LN = $ln(8.0);
  localparam real EX = $exp(1.0);
  localparam real PW = $pow(2.0, 3.0);
  localparam real AT = $atan2(1.0, 1.0);
  localparam UNTYPED = $hypot(3.0, 4.0);
  localparam int N = $rtoi($log10(1000.0) + 0.5);

  logic [N-1:0] v;

  initial begin
    $display(":assert: (abs(%f - 2.079442) < 1e-5)", LN);
    $display(":assert: (abs(%f - 2.718282) < 1e-5)", EX);
    $display(":assert: (abs(%f - 8.0) < 1e-5)", PW);
    $display(":assert: (abs(%f - 0.785398) < 1e-5)", AT);
    $display(":assert: (abs(%f - 5.0) < 1e-5)", UNTYPED);
    $display(":assert: (%0d == 3)", $bits(v));
  end
endmodule
