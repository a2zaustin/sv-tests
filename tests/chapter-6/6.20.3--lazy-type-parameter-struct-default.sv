// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/fixtures/formatter_corpus/x_tb_shapes.sv
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_type_parameter_struct_default
:description: type parameter whose default is a struct type written in place
:tags: 6.20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub #(
  parameter type pair_t = struct packed {
    logic [2:0] a;
    logic       b;
  }
) (
  output pair_t p
);
  assign p.a = 3'd5;
  assign p.b = 1'b1;
endmodule

module top;
  logic [3:0] raw;
  sub u_sub (.p(raw));

  initial begin
    #1;
    $display(":assert: (%0d == 11)", raw);
  end
endmodule
