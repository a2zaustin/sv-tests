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
:name: lazy_upward_sibling_instance
:description: upward reference to an instance in the parent module
:tags: 23.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module dut_t;
  logic [7:0] x;
  initial x = 8'd11;
  if (1) begin : g
    logic [7:0] y;
    initial y = 8'd22;
  end
endmodule

module mon;
  initial begin
    #1;
    $display(":assert: (%0d == 11)", dut.x);
    $display(":assert: (%0d == 22)", dut.g.y);
    $display(":assert: (%0d == 11)", top.dut.x);
  end
endmodule

module top;
  dut_t dut ();
  mon m ();
endmodule
