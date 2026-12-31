// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/357


/*
:name: extern_module_wildcard_ports
:description: module header taking its ports from an extern declaration
:tags: 23.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
extern module sub #(parameter int N = 3)(input logic [N-1:0] a, output logic [N-1:0] b);

module sub(.*);
  assign b = ~a;
endmodule

module top;
  logic [2:0] a;
  wire [2:0] b;

  sub u(.a(a), .b(b));

  initial begin
    a = 3'b010;
    #1 $display(":assert: ('%b' == '101')", b);
  end
endmodule
