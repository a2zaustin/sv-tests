// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/502


/*
:name: pattern_port_connection
:description: assignment patterns connected to unpacked array ports
:tags: 23.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module sub(input logic [7:0] p [3], input logic [7:0] q [2:0]);
endmodule

module top;
  sub u1(.p('{default: 8'd7}), .q('{3{8'd12}}));
  sub u2(.p('{1: 8'd5, default: 8'd1}), .q('{8'd4, 8'd5, 8'd6}));

  initial begin
    #1;
    $display(":assert: ((%0d == 7) and (%0d == 7) and (%0d == 7))", u1.p[0], u1.p[1], u1.p[2]);
    $display(":assert: ((%0d == 12) and (%0d == 12) and (%0d == 12))", u1.q[0], u1.q[1], u1.q[2]);
    $display(":assert: ((%0d == 1) and (%0d == 5) and (%0d == 1))", u2.p[0], u2.p[1], u2.p[2]);
    $display(":assert: ((%0d == 6) and (%0d == 5) and (%0d == 4))", u2.q[0], u2.q[1], u2.q[2]);
  end
endmodule
