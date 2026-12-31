// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/test_name_resolution.cpp
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_alternatives_share_block_name
:description: both branches of a conditional generate use one block name
:tags: 27.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sel #(
  parameter bit P = 0
) (
  input  logic a,
  output logic y
);
  if (P) begin : g
    logic t;
    assign t = a;
  end else begin : g
    logic t;
    assign t = ~a;
  end
  assign y = g.t;
endmodule

module top;
  logic a, y0, y1;
  sel #(.P(0)) u0 (.a(a), .y(y0));
  sel #(.P(1)) u1 (.a(a), .y(y1));

  initial begin
    a = 1'b1;
    #1;
    $display(":assert: (%0d == 0)", y0);
    $display(":assert: (%0d == 1)", y1);
  end
endmodule
