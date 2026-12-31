// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/433


/*
:name: lazy_nested_module_outer_names
:description: nested modules use names of the module around them, a portless one is instantiated implicitly
:tags: 23.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic [7:0] level;
  logic [7:0] seen;
  logic [7:0] sum;

  module probe;
    assign seen = level + 8'd1;
  endmodule

  module add (
    input  logic [7:0] x,
    output logic [7:0] y
  );
    assign y = x + level;
  endmodule

  add u_add (.x(8'd3), .y(sum));

  initial begin
    level = 8'd42;
    #1;
    $display(":assert: (%0d == 43)", seen);
    $display(":assert: (%0d == 45)", sum);
  end
endmodule
