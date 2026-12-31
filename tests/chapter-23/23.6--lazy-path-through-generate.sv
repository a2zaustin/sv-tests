// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/80
// Based on https://github.com/lazyverilog/LazyVerilog/issues/92
// Based on https://github.com/lazyverilog/LazyVerilog/issues/108


/*
:name: lazy_path_through_generate
:description: hierarchical names through instances and generate blocks
:tags: 23.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf #(
  parameter int ID = 0
);
  logic [7:0] stage;
  assign stage = 8'(ID + 16);
endmodule

module dut;
  for (genvar i = 0; i < 2; i++) begin : g_lanes
    leaf #(.ID(i)) u_leaf ();
  end
  if (1) begin : g_wide
    logic [7:0] half;
    assign half = 8'd33;
  end
endmodule

module top;
  dut u_dut ();

  initial begin
    #1;
    $display(":assert: (%0d == 16)", u_dut.g_lanes[0].u_leaf.stage);
    $display(":assert: (%0d == 17)", top.u_dut.g_lanes[1].u_leaf.stage);
    $display(":assert: (%0d == 33)", $root.top.u_dut.g_wide.half);
  end
endmodule
