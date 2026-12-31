// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/816
// Based on https://github.com/aionhw/xezim-core/issues/368
// Based on https://github.com/aionhw/xezim/issues/1537


/*
:name: bits_port_member
:description: $bits of port members and concatenations in constant expressions
:tags: 20.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  typedef struct packed {
    logic [6:0] id;
    logic [2:0] len;
  } req_t;
endpackage

module m(input p::req_t rq, input a, input b);
  localparam int CONCAT = $bits({rq.id, rq.len, a, b});

  logic [$bits(rq.id)-1:0] v;
  wire [7:0] hit;

  for (genvar i = 0; i < $bits(rq.len); i++) begin : g
    assign hit[i] = 1'b1;
  end

  if ($bits(rq.id) == 7) begin : c
    localparam int TAKEN = 1;
  end else begin : c
    localparam int TAKEN = 0;
  end

  initial begin
    #1;
    $display(":assert: (%0d == 12)", CONCAT);
    $display(":assert: (%0d == 7)", $bits(v));
    $display(":assert: (%0d == 3)", $countones(hit));
    $display(":assert: (%0d == 1)", c.TAKEN);
  end
endmodule

module top;
  p::req_t q;

  m u(.rq(q), .a(1'b0), .b(1'b1));
endmodule
