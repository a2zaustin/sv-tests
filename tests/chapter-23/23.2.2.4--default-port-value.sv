// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/473
// Based on https://github.com/aionhw/xezim-core/issues/524


/*
:name: default_input_port_value
:description: default values of omitted scalar and unpacked array input ports
:tags: 23.2.2.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub #(parameter N = 2)(
  input logic [7:0] a = 8'd7,
  input logic [7:0] p [N] = '{default: '1},
  input logic [7:0] q [2] = '{8'd1, 8'd2}
);
endmodule

module top;
  sub u1();
  sub u2(.a(8'd3));

  initial begin
    #1;
    $display(":assert: (%0d == 7)", u1.a);
    $display(":assert: ((%0d == 255) and (%0d == 255))", u1.p[0], u1.p[1]);
    $display(":assert: ((%0d == 1) and (%0d == 2))", u1.q[0], u1.q[1]);
    $display(":assert: (%0d == 3)", u2.a);
    $display(":assert: (%0d == 255)", u2.p[1]);
  end
endmodule
