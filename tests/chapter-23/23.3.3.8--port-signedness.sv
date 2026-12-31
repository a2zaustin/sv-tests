// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1546
// Based on https://github.com/aionhw/xezim/issues/1324


/*
:name: port_signedness
:description: signedness is not passed through ports
:tags: 23.3.3.8
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module usub(input logic [7:0] v, output logic neg);
  assign neg = v < 0;
endmodule

module ssub(input logic signed [7:0] v, output logic neg);
  assign neg = v < 0;
endmodule

module top;
  logic signed [7:0] s [2];
  logic [7:0] u [2];
  wire n1, n2;

  usub u1(.v(s[1]), .neg(n1));
  ssub u2(.v(u[1]), .neg(n2));

  initial begin
    s[1] = -8'sd5;
    u[1] = 8'hfb;
    #1;
    $display(":assert: ((%0d == 251) and (%0d == 0))", u1.v, n1);
    $display(":assert: ((%0d == -5) and (%0d == 1))", u2.v, n2);
  end
endmodule
