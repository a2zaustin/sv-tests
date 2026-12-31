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
:name: lazy_type_parameter_types_next
:description: a type parameter used as the type of the next parameter in the list
:tags: 6.20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module gen #(
  parameter type D = logic,
  parameter D INIT = 0
) (
  output D q
);
  assign q = INIT;
endmodule

module top;
  byte a;
  logic [3:0] b;
  logic c;

  gen #(.D(byte), .INIT(-3)) u_byte (.q(a));
  gen #(.D(logic [3:0]), .INIT(-3)) u_nibble (.q(b));
  gen u_default (.q(c));

  initial begin
    #1;
    $display(":assert: (%0d == -3)", a);
    $display(":assert: (%0d == 13)", b);
    $display(":assert: (%0d == 0)", c);
  end
endmodule
