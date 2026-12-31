// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/431


/*
:name: lazy_wildcard_connection_override
:description: an explicit connection takes precedence over a .* connection
:tags: 23.3.2.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub (
  input  logic [7:0] d,
  input  logic [7:0] k,
  output logic [7:0] q,
  output logic       spare
);
  assign q = d + k;
  assign spare = d[0];
endmodule

module top;
  logic [7:0] d, k, q;
  logic [7:0] other;

  sub u_sub (.*, .d(other), .spare());

  initial begin
    d = 8'd1;
    k = 8'd2;
    other = 8'd9;
    #1;
    $display(":assert: (%0d == 11)", q);
  end
endmodule
